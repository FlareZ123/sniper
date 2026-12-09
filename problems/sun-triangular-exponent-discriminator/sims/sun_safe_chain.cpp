// Search only: exact certificates are independently checked by verify_safe_chain.py.
// g++ -O3 -std=c++17 sun_safe_chain.cpp -lgmpxx -lgmp -o sun_safe_chain
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
static bool trial(uint64_t n){if(n<2)return false;if(n%2==0)return n==2;for(uint64_t d=3;d*d<=n;d+=2)if(n%d==0)return false;return true;}
static unsigned inv(unsigned x,unsigned p){int a=x,b=p,u=1,v=0;while(b){int q=a/b,t=a-q*b;a=b;b=t;t=u-q*v;u=v;v=t;}assert(a==1);return (u%int(p)+p)%p;}
// Returns an exact Pocklington witness for known prime r>sqrt(N), or zero.
static unsigned witness(const Z& N,const Z& r){
    const Z e=N-1,f=e/r;
    Z y,g;
    for(unsigned a=2;a<=11;a++){
        const Z base=a;
        mpz_powm(y.get_mpz_t(),base.get_mpz_t(),e.get_mpz_t(),N.get_mpz_t());
        if(y!=1)return 0;
        mpz_powm(y.get_mpz_t(),base.get_mpz_t(),f.get_mpz_t(),N.get_mpz_t());
        y-=1;mpz_gcd(g.get_mpz_t(),y.get_mpz_t(),N.get_mpz_t());
        if(g==1)return a;
        if(g!=N)return 0;
    }
    return 0;
}
int main(int argc,char**argv){
    if(argc!=3){std::cerr<<"usage: sun_safe_chain TARGET_DECIMAL_DIGITS output.tsv\n";return 2;}
    unsigned digits=std::stoul(argv[1]);
    Z goal;mpz_ui_pow_ui(goal.get_mpz_t(),10,digits-1);
    std::ofstream out(argv[2]);if(!out)return 2;
    std::vector<unsigned> small;for(unsigned p=3;p<=12000;p+=2)if(trial(p))small.push_back(p);
    std::vector<Z> known;
    for(unsigned k=4;k<=31;k++){
        uint64_t p=(uint64_t(1)<<k)+1;while(!trial(p))p+=2;
        known.emplace_back((unsigned long)p);out<<"S\t"<<p<<'\n';
    }
    Z prev=1999998383, q0=(prev-1)/2;assert(trial(prev.get_ui())&&trial(q0.get_ui()));
    out<<"P\t"<<prev<<'\n';known.push_back(q0);known.push_back(prev);
    std::sort(known.begin(),known.end());
    unsigned step=0;uint64_t trials=0;
    const unsigned block=1u<<17;
    while(prev<goal){
        Z hi=6*((prev+1)/4+1)-5; // exact next allowable upper endpoint
        Z lo=prev+1; // descend from hi; no heuristic gap assumption in verifier
        Z qhi=(hi-1)/2,sqrtq;mpz_sqrt(sqrtq.get_mpz_t(),qhi.get_mpz_t());
        size_t ix=std::upper_bound(known.begin(),known.end(),sqrtq)-known.begin();
        bool found=false;Z pnew,qnew,rnew;unsigned wq=0,wp=0;
        for(size_t ri=ix;ri<known.size()&&ri<ix+32&&!found;ri++){
            const Z r=known[ri];if(r*r<=qhi)throw std::runtime_error("bad carrier");
            Z den=4*r,s=(hi-3)/den,sl=(lo-3+den-1)/den;
            if(s<sl||s<=0)continue;
            std::vector<std::pair<unsigned,std::pair<unsigned,unsigned>>> roots;
            for(unsigned l:small){unsigned x=mpz_fdiv_ui(r.get_mpz_t(),l);if(!x)continue;
                unsigned rq=(l-inv((2*x)%l,l))%l,rp=(l-(3*inv((4*x)%l,l))%l)%l;
                roots.push_back({l,{rq,rp}});
            }
            uint64_t raw=0;
            while(s>=sl&&raw<16000000&&!found){
                Z remaining=s-sl+1;unsigned take=remaining<block?remaining.get_ui():block;
                std::vector<uint8_t> good(take,1);
                for(const auto& item:roots){unsigned l=item.first,b=mpz_fdiv_ui(s.get_mpz_t(),l);unsigned u=(b+l-item.second.first)%l,v=(b+l-item.second.second)%l;
                    for(unsigned j=u;j<take;j+=l)good[j]=0;
                    for(unsigned j=v;j<take;j+=l)good[j]=0;
                }
                const Z two_r=2*r;Z q=two_r*s+1;
                for(unsigned j=0;j<take;j++,q-=two_r)if(good[j]){
                    trials++;
                    unsigned a=witness(q,r);if(!a)continue;
                    Z p=2*q+1;unsigned b=witness(p,q);if(!b)continue;
                    found=true;pnew=p;qnew=q;rnew=r;wq=a;wp=b;break;
                }
                s-=take;raw+=take;
            }
        }
        if(!found){std::cerr<<"search exhausted after "<<step<<" steps, last prime "<<prev<<"\n";return 1;}
        assert(pnew>prev&&pnew<=hi&&rnew*rnew>qnew&&qnew*qnew>pnew);
        out<<"C\t"<<pnew<<'\t'<<rnew<<'\t'<<wq<<'\t'<<wp<<'\n';out.flush();
        known.insert(std::upper_bound(known.begin(),known.end(),qnew),qnew);
        known.insert(std::upper_bound(known.begin(),known.end(),pnew),pnew);
        prev=pnew;step++;
        if(step%25==0)std::cerr<<"step "<<step<<", digits "<<mpz_sizeinbase(prev.get_mpz_t(),10)<<", tested "<<trials<<"\n";
    }
    std::cerr<<"complete: "<<step<<" extension primes; tested "<<trials<<" candidates; n <= "<<(prev+1)/4<<"\n";
}
