from thali_check import check_service, main


def test_service_ok():
    assert check_service("api", True) == "ok"

def test_service_down_returns_reason():
    assert "timeout" in check_service("redis", False)

def test_exit_code_is_1_on_any_failure():
    assert main(["--env", "broken"]) == 1