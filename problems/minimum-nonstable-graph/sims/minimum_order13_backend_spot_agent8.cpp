#define main pinned_certificate_main
#include "minimum_order13.cpp"
#undef main

int main() {
    std::cout << "GMP " << gmp_version << "\n";
    while (std::cin >> r) {
        assert(1 <= r && r <= 12);
        Vec p{};
        for (int k = 0; k <= r; ++k) {
            unsigned x;
            std::cin >> x;
            assert(x <= UINT16_MAX);
            p[k] = static_cast<uint16_t>(x);
        }
        std::cout << r << " " << exact_stable(p) << "\n";
    }
}
