import os

import httpx


def test_checkout_500_g_de_pommes() -> None:
    """Vérifier le ticket de 500 g de pommes sur la version candidate.

    Returns:
        None: Le test réussit si le statut et le total correspondent à l'attendu.

    Raises:
        AssertionError: Si le statut ou le total diffère de l'attendu.
    """
    base_url = os.environ["BASE_URL"]
    expected_total = int(os.environ["EXPECTED_TOTAL_CENTS"])

    response = httpx.post(
        f"{base_url}/checkout", json={"items": [{"product_id": "apples", "quantity": 500}]}
    )

    assert response.status_code == 200
    assert response.json()["total_cents"] == expected_total
