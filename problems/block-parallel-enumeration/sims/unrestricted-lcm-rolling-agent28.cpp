// Agent28: rolling sparse unrestricted cyclic-schedule count, exact GMP integers.
// Diagnostic implementation uses std::unordered_map; the analytic deterministic
// bound uses balanced-tree dictionaries. Each length sweeps label counts downward
// so all smaller-label source states are still from the previous length layer.
// Build from the problem directory:
// g++ -O3 -std=c++17 sims/unrestricted-lcm-rolling-agent28.cpp -lgmpxx -lgmp -o /tmp/unrestricted-lcm-rolling-agent28

#include <gmpxx.h>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
#include <sys/resource.h>

using u64=std::uint64_t;
using Map=std::unordered_map<u64,mpz_class>;
using Clock=std::chrono::steady_clock;

struct Guard {
    Clock::time_point start=Clock::now();
    double seconds;
    long max_kib;
    double elapsed() const {
        return std::chrono::duration<double>(Clock::now()-start).count();
    }
    long memory() const { struct rusage u; getrusage(RUSAGE_SELF,&u); return u.ru_maxrss; }
    void check() const {
        if(elapsed()>seconds)throw std::runtime_error("runtime guard reached");
        if(memory()>max_kib)throw std::runtime_error("memory guard reached");
    }
};

static std::vector<int> primes(int N) {
    std::vector<int> v;
    for(int p=2;p<=N;p++) {
        bool ok=true;
        for(int q:v){if(q*q>p)break;if(p%q==0){ok=false;break;}}
        if(ok)v.push_back(p);
    }
    return v;
}

static std::vector<std::vector<u64>> expected_orders(int N) {
    // Independent scalar generating product: one maximum power per prime.
    // Coefficients count exact sum costs; prefix sums pad with singleton rows.
    auto ps=primes(N);
    std::vector<std::vector<u64>> ans(N+1,std::vector<u64>(N+1));
    for(int cap=0;cap<=N;cap++) {
        std::vector<u64> a(N+1);a[0]=1;
        for(int p:ps) {
            if(p>cap)break;
            auto b=a;
            for(int q=p;q<=cap;) {
                for(int s=q;s<=N;s++)b[s]+=a[s-q];
                if(q>cap/p)break;
                q*=p;
            }
            a.swap(b);
        }
        u64 total=0;
        for(int s=0;s<=N;s++){total+=a[s];ans[cap][s]=total;}
    }
    // At cap0 only the empty schedule exists; the formula above allowed
    // singleton padding, which becomes valid from cap1 onward.
    for(int s=1;s<=N;s++)ans[0][s]=0;
    return ans;
}

static u64 checked_lcm(u64 a,u64 b) {
    u64 c=a/std::gcd(a,b);
    if(c>UINT64_MAX/b)throw std::runtime_error("period key overflow");
    return c*b;
}

int main(int argc,char**argv) {
    const int N=argc>1?std::stoi(argv[1]):120;
    const double limit=argc>2?std::stod(argv[2]):240.0;
    const int megabytes=argc>3?std::stoi(argv[3]):850;
    if(N<1||N>1000||limit<=0||megabytes<64)return 2;
    struct rlimit memlim{rlim_t(megabytes)*1024*1024,rlim_t(megabytes)*1024*1024};
    if(setrlimit(RLIMIT_AS,&memlim))return 3;
    Guard guard{{Clock::now()},limit,long(megabytes)*1024};
    u64 transitions=0,cardinality_checks=0;
    try {
        auto expected=expected_orders(N);
        std::vector<Map> D(N+1);
        u64 max_keys=0;
        for(int s=0;s<=N;s++) {
            D[s].reserve(expected[N][s]);
            max_keys+=expected[N][s];
        }
        D[0][1]=1;
        std::vector<mpz_class> factorials(N+1);factorials[0]=1;
        for(int s=1;s<=N;s++)factorials[s]=factorials[s-1]*s;
        for(int j=1;j<=N;j++) {
            // Descending s is essential: source s-jm is never yet updated.
            for(int s=N;s>=j;s--) {
                for(int m=1;m<=s/j;m++) {
                    int tail=s-j*m;
                    if(D[tail].empty())continue;
                    mpz_class den,power,local;
                    mpz_pow_ui(power.get_mpz_t(),factorials[m].get_mpz_t(),j);
                    den=factorials[tail]*power;
                    if(!mpz_divisible_p(factorials[s].get_mpz_t(),den.get_mpz_t()))
                        throw std::runtime_error("nonintegral local factor");
                    mpz_divexact(local.get_mpz_t(),factorials[s].get_mpz_t(),den.get_mpz_t());
                    for(auto const& [L,value]:D[tail]) {
                        const u64 T=checked_lcm(L,j);
                        auto [it,inserted]=D[s].try_emplace(T,0);
                        mpz_addmul(it->second.get_mpz_t(),local.get_mpz_t(),value.get_mpz_t());
                        if((++transitions&1048575)==0)guard.check();
                    }
                }
            }
            for(int s=0;s<=N;s++) {
                if(D[s].size()!=expected[j][s]) {
                    std::cerr<<"cardinality mismatch j="<<j<<" s="<<s
                             <<" actual="<<D[s].size()<<" expected="<<expected[j][s]<<"\n";
                    throw std::runtime_error("prime-power state cardinality mismatch");
                }
                ++cardinality_checks;
            }
            guard.check();
            if(j==1||j%10==0||j==N) {
                std::cerr<<"{\"completed_length\":"<<j<<",\"n\":"<<N
                         <<",\"seconds\":"<<guard.elapsed()<<",\"peak_kib\":"<<guard.memory()
                         <<",\"n_periods\":"<<D[N].size()<<",\"transitions\":"<<transitions<<"}\n";
            }
        }
        u64 divisions=0;
        std::cout<<"{\n  \"status\":\"PASS\",\n  \"maximum_n\":"<<N
                 <<",\n  \"counts\":[\n";
        for(int s=0;s<=N;s++) {
            mpz_class cyclic=0,zero=0,quotient;
            u64 maximum_period=1;
            for(auto const& [L,count]:D[s]) {
                // Linux unsigned long is 64-bit in this build. Guard explicitly.
                static_assert(sizeof(unsigned long)>=sizeof(u64));
                if(!mpz_divisible_ui_p(count.get_mpz_t(),static_cast<unsigned long>(L)))
                    throw std::runtime_error("cyclic period divisibility failure");
                mpz_divexact_ui(quotient.get_mpz_t(),count.get_mpz_t(),static_cast<unsigned long>(L));
                cyclic+=quotient;zero+=count;maximum_period=std::max(maximum_period,L);++divisions;
            }
            std::cout<<"    {\"n\":"<<s<<",\"periods\":"<<D[s].size()
                     <<",\"maximum_period\":\""<<maximum_period<<"\",\"zero\":\""<<zero
                     <<"\",\"star\":\""<<cyclic<<"\"}"<<(s==N?"\n":",\n");
        }
        std::cout<<"  ],\n  \"transitions\":"<<transitions
                 <<",\n  \"cardinality_checks\":"<<cardinality_checks
                 <<",\n  \"exact_divisions\":"<<divisions
                 <<",\n  \"stored_keys\":"<<max_keys
                 <<",\n  \"seconds\":"<<guard.elapsed()
                 <<",\n  \"peak_kib\":"<<guard.memory()<<"\n}\n";
    }catch(std::exception const&e) {
        std::cerr<<"{\"status\":\"STOP\",\"reason\":\""<<e.what()
                 <<"\",\"seconds\":"<<guard.elapsed()<<",\"peak_kib\":"<<guard.memory()
                 <<",\"transitions\":"<<transitions<<"}\n";
        return 1;
    }
}
