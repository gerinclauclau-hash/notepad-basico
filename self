import tkinter as tk
from tkinter import filedialog, messagebox

class Notepad:
    def __init__(self, root):
        self.root = root
        self.root.title("Meu Notepad")
        self.root.geometry("600x400")

        # Área de texto
        self.text_area = tk.Text(self.root, wrap="word", undo=True)
        self.text_area.pack(fill="both", expand=1)

        # Barra de rolagem
        scroll = tk.Scrollbar(self.text_area)
        scroll.pack(side="right", fill="y")
        self.text_area.config(yscrollcommand=scroll.set)
        scroll.config(command=self.text_area.yview)

        # Menu
        menu = tk.Menu(self.root)
        self.root.config(menu=menu)

        file_menu = tk.Menu(menu, tearoff=0)
        menu.add_cascade(label="Arquivo", menu=file_menu)
        file_menu.add_command(label="Novo", command=self.new_file)
        file_menu.add_command(label="Abrir", command=self.open_file)
        file_menu.add_command(label="Salvar", command=self.save_file)
        file_menu.add_separator()
        file_menu.add_command(label="Sair", command=self.root.quit)

        edit_menu = tk.Menu(menu, tearoff=0)
        menu.add_cascade(label="Editar", menu=edit_menu)
        edit_menu.add_command(label="Copiar", command=lambda: self.text_area.event_generate("<<Copy>>"))
        edit_menu.add_command(label="Colar", command=lambda: self.text_area.event_generate("<<Paste>>"))
        edit_menu.add_command(label="Cortar", command=lambda: self.text_area.event_generate("<<Cut>>"))

        help_menu = tk.Menu(menu, tearoff=0)
        menu.add_cascade(label="Ajuda", menu=help_menu)
        help_menu.add_command(label="Sobre", command=self.about)

        self.current_file = None

    def new_file(self):
        self.text_area.delete(1.0, tk.END)
        self.current_file = None

    def open_file(self):
        file = filedialog.askopenfilename(defaultextension=".txt",
                                          filetypes=[("Arquivos de Texto", "*.txt"), ("Todos os arquivos", "*.*")])
        if file:
            self.current_file = file
            with open(file, "r", encoding="utf-8") as f:
                self.text_area.delete(1.0, tk.END)
                self.text_area.insert(tk.END, f.read())

    def save_file(self):
        if self.current_file:
            with open(self.current_file, "w", encoding="utf-8") as f:
                f.write(self.text_area.get(1.0, tk.END))
        else:
            file = filedialog.asksaveasfilename(defaultextension=".txt",
                                                filetypes=[("Arquivos de Texto", "*.txt"), ("Todos os arquivos", "*.*")])
            if file:
                self.current_file = file
                with open(file, "w", encoding="utf-8") as f:
                    f.write(self.text_area.get(1.0, tk.END))

    def about(self):
        messagebox.showinfo("Sobre", "Notepad básico feito em Python com Tkinter")

if __name__ == "__main__":
    root = tk.Tk()
    app = Notepad(root)
    root.mainloop()
