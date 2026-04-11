import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/event_model.dart';
import '../controllers/event_controller.dart';
import '../widgets/app_form_field.dart';
import '../widgets/submit_button.dart';
import '../widgets/glass_container.dart';

class EventFormView extends StatefulWidget {
  final EventModel? eventToEdit;
  
  const EventFormView({super.key, this.eventToEdit});

  @override
  State<EventFormView> createState() => _EventFormViewState();
}

class _EventFormViewState extends State<EventFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _locController;
  late TextEditingController _imgController;
  late TextEditingController _tagController;
  
  DateTime _selectedDate = DateTime.now();
  bool _isPublished = false;
  List<String> _gallery = [];

  @override
  void initState() {
    super.initState();
    final e = widget.eventToEdit;
    _titleController = TextEditingController(text: e?.title ?? '');
    _descController = TextEditingController(text: e?.description ?? '');
    _locController = TextEditingController(text: e?.location ?? '');
    _imgController = TextEditingController(text: e?.imageUrl ?? '');
    _tagController = TextEditingController(text: e?.tag ?? 'Geral');
    if (e != null) {
      _selectedDate = e.date;
      _isPublished = e.isPublished;
      _gallery = List.from(e.gallery);
    }
  }

  void _saveEvent() async {
    if (_formKey.currentState?.validate() ?? false) {
      final newEvent = EventModel(
        id: widget.eventToEdit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descController.text,
        location: _locController.text,
        imageUrl: _imgController.text,
        date: _selectedDate,
        tag: _tagController.text,
        isPublished: _isPublished,
        gallery: _gallery,
      );

      try {
        if (widget.eventToEdit == null) {
          await context.read<EventController>().addEvent(newEvent);
        } else {
          await context.read<EventController>().updateEvent(newEvent);
        }
        
        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Evento salvo com sucesso!', style: TextStyle(color: Theme.of(context).primaryColor))),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao salvar: $e', style: const TextStyle(color: Colors.white)), backgroundColor: Colors.redAccent),
          );
        }
      }
    }
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  void _addImageToGallery() {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Adicionar Imagem à Galeria'),
      content: AppFormField(controller: ctrl, label: 'URL da Imagem', icon: Icons.image, validator: (v) => null),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        TextButton(onPressed: () {
          if (ctrl.text.isNotEmpty) {
            setState(() => _gallery.add(ctrl.text));
          }
          Navigator.pop(context);
        }, child: const Text('Adicionar')),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final fd = '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}';
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: GlassContainer(
        width: 800,
        height: MediaQuery.of(context).size.height * 0.9,
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.eventToEdit == null ? 'Novo Evento' : 'Editar Evento', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const Divider(color: Color(0xFF424242)),
            const SizedBox(height: 16),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    AppFormField(
                      controller: _titleController,
                      label: 'Título',
                      icon: Icons.title,
                      validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
                    ),
                    const SizedBox(height: 16),
                    AppFormField(
                      controller: _descController,
                      label: 'Descrição Longa',
                      icon: Icons.description,
                      maxLines: 4,
                      validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: AppFormField(
                            controller: _locController,
                            label: 'Local',
                            icon: Icons.location_on,
                            validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: AppFormField(
                            controller: _tagController,
                            label: 'Categoria',
                            icon: Icons.label,
                            validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    AppFormField(
                      controller: _imgController,
                      label: 'URL da Imagem Principal',
                      icon: Icons.image,
                      validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            title: const Text('Data do Evento'),
                            subtitle: Text(fd),
                            leading: const Icon(Icons.calendar_today),
                            onTap: _pickDate,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(color: Color(0xFF424242)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: SwitchListTile(
                            title: const Text('Status'),
                            subtitle: Text(_isPublished ? 'Público' : 'Rascunho'),
                            value: _isPublished,
                            onChanged: (v) => setState(() => _isPublished = v),
                            activeTrackColor: Theme.of(context).primaryColor.withAlpha(50),
                            activeThumbColor: Theme.of(context).primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(color: Color(0xFF424242)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Galeria de Imagens', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        TextButton.icon(
                          onPressed: _addImageToGallery,
                          icon: const Icon(Icons.add),
                          label: const Text('Adicionar'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (_gallery.isEmpty)
                      const Text('Nenhuma imagem na galeria.', style: TextStyle(color: Colors.white54))
                    else
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _gallery.length,
                          itemBuilder: (context, i) => Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(image: NetworkImage(_gallery[i]), fit: BoxFit.cover),
                            ),
                            child: Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                icon: const Icon(Icons.remove_circle, color: Colors.redAccent),
                                onPressed: () => setState(() => _gallery.removeAt(i)),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SubmitButton(onTap: _saveEvent, label: 'SALVAR EVENTO'),
          ],
        ),
      ),
    );
  }
}
