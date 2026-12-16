"""Strict integer separation certificates for middle omissions 400,401,402.
Run from sims with Python 3; no optimizer or third-party dependency.
Depends on previously published fixed-count and one-omission theorems.
"""
import base64, hashlib, struct, zlib
from four_nine_fixed_cardinality61 import prices
from four_nine_omission61 import KNOTS, row_maxima, top, middle

CERTS = {
  "400": [
    593,
    595,
    7246,
    "49415136681cd35c7f978bf0d38a7a499ef5773901635c394d4e105ffeebca8c",
    "eNo1VH9k22kY7/vr+/78ru26VU3tpmZmZmqm5sz+qDk1MzNzzsycmjPnnDqnf5w5ERERX1FRERFREbmKiIioqoioiqqqqqqIiqiYiaiqqIiIe5JzHp/n/TxvkvfN+/z4/PNdCPnQCnKD/+JBy1+Wln9d+vT54+LbD6/fLbyeX3g2//TZ3JPZxw8f3Ju5M3PrzuT05NTk1Ng1NjIywpEmktlklNhsFMzmo3yAUT7ObT0qYZWjcgL8uB7nExq8npAT8ia/CTsTfMBhX44PjA8x/O0oG2cDwFkETh2aJjbcBja4E2kkR/SIxBJzLC1OuWAWU0wRMaKQwopcp9fwGB2jN8QNMamm1e2x6cnpqZmpu7fuTt+ffnD7wZ1HM7P3Ht97cn/u4dNH388+n51/8mLuh6cLz14+fzX/+sXbhXcvf3r14c3Ht4s/fnr/+cNvP/+++Ocvy5//Wvr7Dzda9qIvPuRCAchbEHlRCDkoAlmMAoujMEpBlEMxtInWAWlURFlUQnlURgW0B9ER2kEnwKroANWBNYA1gV0Au0LfUA+1kBtfIi/uIge7cBB7cQg7OAosgcM4hdfwBo7jAk7jEs7hMt7EBxAdA6vjQ3yGK7iFT3Ebf8Vd/A17yCXATYLES0IkQOLA1kmEZEmCbJA0KZI8KZMCOSQ75ITskxqpkCapkjZpkC5pEQ+9In7qoqvUQ2M0QBM0TDN0jW7QFC3RHN2lBXpEd+gpPaBfgbVpnXZpk7rZJQ2wPg0yP4uxFZZiEZZnCVZgGbbDNtkhK7EK22Nn7Ii1WI212TfWZxfMb3VZ0PJYUStgJa2IlbXi1paVtspW3jqwtq2KtWs1rBOradWtK/AufmX5uYuHuI/HeZCneYzneYqXeI7v8wI/4WVe50e8yU/5JfgeeJ/o8aDwiagIiqSIiKxIiC2RFmWxIQ5ESRyKTXEstkUVooaoiAvwHXEuPLIrHNkXEenIuAzLtEzKgszLPbktq/JINmVDXslz6VF9uapWVEKtqZzKqG1VUIdqT9VURbXUV9UF79YdQF21Ie6pc+WB2NEuvaq9OqYDOqFDOgUsB2xLZ/S2zut9XdRHuqyr+kA39Ilu6pq+BNbR57qv29pjOtoxHrNq/CZqVkzcREwKWM6sm01gJZM1OxAdmC1zaLbNsSmbmtk3dWBfTcW0zKm5NGembZqmZ85NH5jH7hif3TOO3TdB222HbK8dth07AlizA3bcDgJCdhJ2U7CbsqN22o7ZWfg0YyfsPKw5ex3ipL0B8X9IDpEF+58PkIfv5YfrAPHhd3OwZgGZ4Xmx4fmDewb3xe1VwArsrEDkB/jg33ggckHUM177yrjsS3hLy3TghYO3NU3VNOCtNchCFXJQgYzsmQJkIm+KwzytQ5ZiJmlCZs0EwHuNY/qQ2yvd1S19Aflu6lNdh0qc6F2oRFHvQG22oFoZvaaTUMGIdqCCbu3Rbah1E6pbV2fqWJ2oXeiCgipCT+RVXCVVSIWVXzmqK/uyBVaTdXkAnVSCjsrJDZmQKRmRUemTftkRPdGELqyKmtgHK4ClwaIiJhwREC7R5+e8Bd1e5Yd8jxf5FkzDOsxDmPu5l/eH89KwqjA9ZatkbVgZmK2YtWI5lsvqsHPWYKfsmO2ybZjULMxqlAWYw3q0A/PcoJXhnBdh5lOgBGHq0IE2XIJO1MgR2SUl0JMUqEoYFMZDXKA7Z0NFKuMizuIkKNgq9uE+aoPe1UAH99A26GIGrYFqOqCmy0uL79+8mHt09/Z18S9T8jbY",
    [
      222892766,
      4403941,
      180230818,
      38256969,
      1038
    ]
  ],
  "401": [
    591,
    597,
    15676,
    "c8280c9b15c10d1f17b46c5bc3b61f2c57c7c3ddc50df3db608e82b536d25447",
    "eNoNjH1w0ucBgO/9/L3vO3Vae3a9fm+uXdtru7br2nXtdr1eu+687nrt1vW6bt3WXe+6j7veej2vu96NICGIhCBBggSTmCAiJUhIJJhgRFQSIyJSggSRsEgiRYqIiAQTMv96nuefZ/XopvLf3R8lPs5+WP1L5P36H43vNt4zvT3y25E3HW9l3lBtSbzqei3xcvCV9M+8L2Weyz/f83TuWc2TiadKj/kfqz0cfcSweWJz6sG+B5T32e8p3CX/nvrO4p3JDYGNvvXxDX3rVRvU3+1fexN8MAoeOYf3wiN0CByg2+CqNIpWpCHUyb5F+9kCWmHfoGu3/QBvxy18Bs+xBbz/Nk/zq3iFDZFBvoNc4kfwCt9LrvNO8rVYwNvFPnJEjJNjopccF4fISXGaHBUXyFnRRmbFEDkvdpBTt9l6u1tEJ5nl+3GvOIP38m48xC/g42wVdfCT6CbbhWZZF9rDbsEhNgAXpA54RVoCA9IoaJeOgYN06yn6fAddu0o2dZEHZvHrM1gNDmAfOI+a4CsUgOdgP7wALWgO2vE1EEZb62gGOMjWKfK5i74xRbUgLMXAFKsBO/eiHI9D1Zpp3PcdN6musdDk2jJVrbOy+LoQM6yvcPf6RT59h2dN+g7/mujG/nWNjYV14U2G9fG73BtUd+s2yu8N3um5b2qT9v6Ju/MPuu7xPRS9L/oDy/39Pxx7oP9h60OyH+W+H320tHnq8eTDJ56oPpJ/yvto9ceZx1PP9D1hee7Ek9Wfmp8uvRB6xv7z2E/yL2mez/4i8ILjldCL8lf1L6teM/4y+6v+VxK/rr+6vEX+ev43I28U3urZ4n7H/6blXflb3vcab5v/YP5d/5+qv0/+ufq+96PCB7KPqx+WPyn8LftPy8cjn85/kvu35V/Vzw2fRr/o+2ziS9nW/H/l/7FtA9EvK62g1AICatCvAIEOkGkD2k6Q1YCIEdh1IGgGBgPI7AGJLuDcC5pmkNgHZL1g2Q76BoBjEARswOAByq+A6xBwHgTJw2BsGOgnwMQoqB8DTj/whUD5KMhPg9Jx4IyA6UkQiwFHGKjPA8M5kLgAwjMgnQWJWWBcAJYMOJEHphxwlEA4DxzXQbwE5A2guQ6Wm8BRB7FtML0M7NthrgVWtTChhHYDDLTD9G5o7ITaXijfDe0DsN4DawfgtBXWD8KcDUZ8UOWCU4fhsg8Gg9Dgh/kQDAWhKwLtJ+F0HAbD0DsLfV9DXQaqU3B6AdrmoK8IszkYrkB1EZqXYPMarK7A5BLMtiJjE2rakV+BpjuRXoN6dqOmHil6UcWE1DYk60VKJ5LZkGIYqZ3IOYZGhlE0gAxjyD+JKgEUjKD0JJqfQcazaD6NvDPInkPOFMoUkXwBRSoocAVllpCzgjIyPN9AjjYcacHBDuxTYVMXLnZgZw82dGH/PuzuwQEn1tpwfhjHnXhxHIeHcSWIw+M4ewoXg9h5DjdO4UASy2K4ModzSZy6jJtzeLmEg3kcqOGJq9jTxJ4aLrYS2SrWtpNyKzHsIql2ErYQzy4SHyDhPST5FSlbiW6Y+AZJeoyUR4juOCn4SXCamE6ScIyEwySRIp440c4TxUVS+4Z4c8RSIcoiSSwRQ5UEWmjzFvFvp8Ft1LiTVnfQkonKO+nEXqrvpm47dQxQjZsGHdTkoyoP7TlKFw/Taoh6A7QYoeVJmpuh+bPUHKO5aRpI0sY5Wp+j5lkav0wX/0ctZWr9hmZqNFemsRWqqFNPqxRs0pRGyiqlmkHK6yTdHklrlnx2qWKVAh6pclBaPCKlx6XKKckyKQVjUiIq1S9K/rTkKUjJvBS9IQWvS24ZSzYl6w4W3s6qu5jPwPR9TNfLFg8w/QEWGGbFg8wxzkrDLHKYVfaxuoudsLORQyznYuFx5vKy4jGWGmfNKdZ3jKkjrDzFzHFWPMM8s0wdY4EMUyVZPcdKF1mjwDQ5pr3GAgWmvMl6yky1woI1lpDz1DILq7hWzgvtXK7iKT13tHOFiSv0PGfhfV1cOcDzFm6yc10/bwzyio0XPVw/yMujXD3Eg0d43cv1QZ4e5/0hPn+UG6e5JcDd5/iJSZ6L8cJp7jvPFVHeuMDlcT4/x31JHrrEjWlevMzlWa6+wpU57ipxRZ47r3PNFe6p8ekSry3x/DVuWuHaG9y/yl03uWabmG5wq1I0l3mqTYyscptaWFpEQiMS20SuXVRbhbNDVNqEaqdQq0VWL1Q7RNMgDBqh2SUSWuHqEt4OodktLDohN4u6TiyaRXOnKJuFUy/S3ULdKardQtchvL1C3ynUFtHUi7hJKEyi2S1CepHsFkW90HYL/+15txjRi4BZzO8UCrPw7hT9u0VYK0xmUe4Qxi7R1IrFXUKuFRmDcGmEsVPk1MK9U9RVYr5DmNpErF2oW4Vjh0jJRVUl7DJhVIrcCk9vE4sN3t8irHUua3L3Da6+xeev8fxNHinx4nVeKXBjmSsuc3eRqy9xV57L5rgxx+uzvJjhxRnun+V9MW6c4ZozPBTl3pPcHOGFIE+GuO0InzjG86O8NM6TLq49zK2D3OvmXhtPObitj/usXGPm+T3cZeARI/e283AHV7bxhoprZFwm5xNLTL3MfBU2VmX9V1ixyKw5NrbAsmnWl2GlOJtIMMsZNhZhkZMsFmLuIywywbyHmMzLLIOsMsgSVjaxjxksTLaHRTtZrZPl1Uy5gxVaWLWFWetSpC7Nl6TkVam2IAUWJH1aKl6Q9DFJEZPUU1J0UrKPS9FxyTQkBd2S1iaV90mubsnULbl0UlYn2ZVSRSnFl2ntFp0o09RVqlugy5dobpZOJWnxDJ0PU1eQmo9RtZc2RqjSQSN2GuuhKgvVddKUjhpVVNtKLcuk5yZxXSXVAsnPE+UcSc0QeYyoTxH3SVLyk7KPZA+SgINYrMTUQwxdJLqTaNVEqSCxBm7WcOBbnMzj+hzWXcChGJZHcOUEDh3FrlEs92DbAaywYns3Du3CVQ0Ot2HTKkosoXQZFa+g8jxKXEQTcTRyFtlCqBBA/lFk86CsHS0OoIgZFQyovAONKZFxBYZuwmYJ5vOwLwt7UtB7DrpOw0YQhv0wNAJ9LujcByN90G+EAS0MtMH8KlDdAPEysCyCWgZkEiAfBb5JYAuA5VGgHgKN/UC2F1h3A5MeyLaDkhwkv9B9pvpH5a+J93veSW8Jv1p7sfrs1OO6zZ57PZvSa7P0/zu5CuI=",
    [
      22290017620,
      440403147,
      18022987362,
      3826626706,
      405
    ]
  ],
  "402": [
    589,
    599,
    24105,
    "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",
    [
      -2234041744,
      -44097327,
      -1801942451,
      -388002175,
      209
    ]
  ]
}

def decode(s,sha):
    vals = []
    prev = delta = shift = 0
    for byte in zlib.decompress(base64.b64decode(s)):
        delta |= (byte & 127) << shift
        if byte & 128:
            shift += 7
        else:
            prev += delta//2 if delta%2 == 0 else -(delta//2)-1
            vals.append(prev)
            delta = shift = 0
    assert len(vals) == 1000 and delta == shift == 0
    assert hashlib.sha256(b''.join(struct.pack('<q',v) for v in vals)).hexdigest() == sha
    return vals + vals[::-1]

def main():
    old = prices(KNOTS,5)
    V0 = row_maxima(old)
    b0 = {d:max(v.values()) for d,v in V0.items()}
    low = (201,202,203,204)
    L0 = sum(b0[d] for d in low)
    T0 = sum(b0[d] for d in range(501,595))
    assert T0 == sum(b0[d] for d in range(501,551)) + top([b0[d] for d in range(551,618)],44)
    assert max(b0[d] for d in range(595,618)) == b0[595]
    assert min(b0[d] for d in range(551,595)) == b0[594]
    for m,(last,upper,slack,sha,enc,expected) in CERTS.items():
        m = int(m)
        # Low set uniqueness: all alternatives have at most this score.
        assert min(b0[d] for d in low) > max(b0[d] for d in range(205,223))
        alt = L0 - min(b0[d] for d in low) + max(b0[d] for d in range(205,223))
        G = L0 + middle(V0,m) + T0 - sum(old)
        assert G == slack and L0-alt > G
        # A forced high may only be replaced by a non-top high.
        assert min(b0[d]-b0[595] for d in range(551,last+1)) > G
        # Inclusion above upper displaces one of the top optional highs.
        assert min(b0[594]-b0[d] for d in range(upper+1,618)) > G
        w = decode(enc,sha)
        V = row_maxima(w)
        b = {d:max(v.values()) for d,v in V.items()}
        P = sum(w)
        L = sum(b[d] for d in low)
        M = middle(V,m)
        T = sum(b[d] for d in range(501,last+1))+top([b[d] for d in range(last+1,upper+1)],94-(last-500))
        gap = P-L-M-T
        assert [P,L,M,T,gap] == expected and gap > 0
        print(m,last,upper,P,L,M,T,gap)
    print("All 223..402 are mandatory in both branches.")

if __name__ == "__main__":
    main()
