from python_uv_template.main import main

def test_main(capsys):
    main()
    captured = capsys.readouterr()
    assert "Hello from python-uv-template!" in captured.out
