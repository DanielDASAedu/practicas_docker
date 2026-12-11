-- Insertar usuarios de demostración.

-- INSERT INTO public.users (name, email)
-- VALUES
--     ('Ada Lovelace', 'ada@example.com'),
--     ('Alan Turing', 'alan@example.com'),
--     ('Grace Hopper', 'grace@example.com')

-- ON CONFLICT (email) DO NOTHING;

	INSERT INTO public.departments(name, localization) 
    VALUES
        ('Informática', 'Alicante'),
        ('Recursos Humanos', 'Madrid');
        
	INSERT INTO public.employees(name, job, dept_id) 
    VALUES
        ('Daniel', 'Programador', 1),
        ('María', 'Asistente', 2);