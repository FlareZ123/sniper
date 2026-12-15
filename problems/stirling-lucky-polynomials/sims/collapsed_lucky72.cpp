// Exact maximum-cutoff Stirling lucky-polynomial recurrence (Agent 72).
// Build: g++ -O3 -std=c++17 collapsed_lucky72.cpp -lgmpxx -lgmp -o lucky72
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <iostream>
#include <map>
#include <string>
#include <tuple>
#include <vector>
using Z=mpz_class;
using V=std::vector<Z>;
struct Solver {
    int N,bits; Z mask;
    std::vector<V> W,bc,T;
    std::map<std::tuple<int,int,int>,Z> kcache,scache;
    std::map<std::pair<int,int>,Z> pcache;
    std::vector<V> Ptab;
    bool grouped;
    Solver(int n,bool g):N(n),grouped(g) {
        Z bound=N+1;for(int j=1;j<=N+1;j++)bound*=2*j-1;
        bits=mpz_sizeinbase(bound.get_mpz_t(),2)+1;
        mask=(Z(1)<<bits)-1;
        W.resize(N+1);bc.resize(N+1);
        for(int b=0;b<=N;b++) {
            W[b].resize(b/2+1,1);
            for(int t=1;t<=b/2;t++)W[b][t]=W[b][t-1]*(b-2*t+1);
            bc[b].resize(b+1);bc[b][0]=1;
            for(int e=1;e<=b;e++)bc[b][e]=bc[b][e-1]*(b-e+1)/e;
        }
    }
    const Z& P(int A,int k) {
        static Z zero=0;if(A<2*k)return zero;
        if(grouped)return Ptab[A][k];
        auto key=std::make_pair(A,k);auto p=pcache.find(key);
        if(p!=pcache.end())return p->second;
        Z z=K(A,1,k)+P(A-1,k);
        return pcache.emplace(key,std::move(z)).first->second;
    }
    const Z& K(int a,int c,int r) {
        static Z zero=0,one=1;if(c==0)return r==0?one:zero;
        assert(a>=2*r&&a+c<=N);
        auto key=std::make_tuple(a,c,r);auto p=kcache.find(key);
        if(p!=kcache.end())return p->second;
        Z z=K(a,c-1,r)<<bits;
        if(c>=2)z+=(c-1)*S(a,c-2,r);
        if(r)z+=S(a-2,c,r-1);
        return kcache.emplace(key,std::move(z)).first->second;
    }
    const Z& S(int a,int b,int r) {
        auto key=std::make_tuple(a,b,r);auto p=scache.find(key);
        if(p!=scache.end())return p->second;
        Z z=K(a,b+1,r);
        for(int t=0;t<=b/2;t++)for(int e=0;e<=r;e++) {
            int k=t+e;if(2*k>a+b-1)break;
            const Z& v=K(a-2*e,b-2*t,r-e);
            if(v!=0)z+=W[b][t]*bc[k][e]*v*P(a+b-1,k);
        }
        return scache.emplace(key,std::move(z)).first->second;
    }
    void kernels() {
        if(!grouped)return;
        // Q[x][L][r] = D/d_c K(x+2r,c,r), c=L-2r.
        int H=std::max(0,N-2); V d(H+2,1);Z D=1;
        for(int c=2;c<=H+1;c++) {
            d[c]=(c-1)*d[c-2];mpz_lcm(D.get_mpz_t(),D.get_mpz_t(),d[c].get_mpz_t());
        }
        bits+=mpz_sizeinbase(D.get_mpz_t(),2);mask=(Z(1)<<bits)-1;
        std::vector<std::vector<V>> Q(H+1);
        for(int x=0;x<=H;x++){Q[x].resize(H-x+1);Q[x][0]={D};}
        Ptab.resize(H+1);for(int a=0;a<=H;a++)Ptab[a].resize(a/2+1);
        for(int L=1;L<=H;L++) {
            int rm=(L-1)/2;
            for(int x=0;x+L<=H;x++) {
                V ans(rm+1);
                for(int r=0;r<(int)Q[x][L-1].size();r++) {
                    int c=L-2*r;Z w=Q[x][L-1][r]*d[c-1];
                    assert(mpz_divisible_p(w.get_mpz_t(),d[c].get_mpz_t()));
                    mpz_divexact(w.get_mpz_t(),w.get_mpz_t(),d[c].get_mpz_t());ans[r]=w<<bits;
                }
                if(L>=2) {
                    int l=L-2,em=l/2,A=x+l-1;V E(em+1);
                    for(int r=0;r<(int)Q[x][l+1].size();r++) {
                        int b=l-2*r;Z w=Q[x][l+1][r]*d[b+1];
                        assert(mpz_divisible_p(w.get_mpz_t(),d[b].get_mpz_t()));
                        mpz_divexact(w.get_mpz_t(),w.get_mpz_t(),d[b].get_mpz_t());E[r]=std::move(w);
                    }
                    for(int k=0;k<=l/2&&2*k<=A;k++) {
                        const Z& p=Ptab[A][k];V conv(em+1);auto &low=Q[x][l-2*k];
                        for(int r=0;r<(int)low.size();r++)if(low[r]!=0)
                            for(int e=0;e<=k;e++)mpz_addmul(conv[r+e].get_mpz_t(),bc[k][e].get_mpz_t(),low[r].get_mpz_t());
                        for(int r=0;r<=em;r++)if(conv[r]!=0)mpz_addmul(E[r].get_mpz_t(),p.get_mpz_t(),conv[r].get_mpz_t());
                    }
                    for(int r=0;r<=rm;r++){if(r<=em)ans[r]+=E[r];if(r>0)ans[r]+=E[r-1];}
                }
                Q[x][L]=std::move(ans);
            }
            if(L%2) {
                int k=(L-1)/2;Z s=0;
                for(int x=0;x+L<=H;x++) {
                    Z v;assert(mpz_divisible_p(Q[x][L][k].get_mpz_t(),D.get_mpz_t()));
                    mpz_divexact(v.get_mpz_t(),Q[x][L][k].get_mpz_t(),D.get_mpz_t());s+=v;Ptab[x+2*k][k]=s;
                }
            }
            if(L%10==0||L==H)std::cerr<<"kernel length "<<L<<"\n";
        }
    }
    const Z& get(int n,int M){return T[n][std::min(n,M)];}
    void aggregate() {
        T={{Z(1)}};auto st=std::chrono::steady_clock::now();
        for(int n=1;n<=N;n++) {
            V row(n+1);Z sa=0,sb=0;
            for(int M=1;M<=n;M++) {
                sa+=get(n-1,M);
                if(M<n)sb+=(n-2+M)*(get(n-1,M)-get(n-1,M-1));
                Z extra=0,w=1;
                for(int r=0;2*r<=n-2-M;r++) {
                    int l=n-2-2*r;
                    if(r)w*=l+M;
                    extra+=w*P(n-2-M,r)*get(l,M);
                }
                row[M]=(sa<<bits)+sb+(n-2+M)*extra;
            }
            T.push_back(std::move(row));
            if(n%10==0||n==N)std::cerr<<"n="<<n<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count()<<"\n";
        }
    }
    V decode(Z p) const {
        assert(p>=0);V v;while(p>0){v.push_back(p&mask);p>>=bits;}
        if(v.empty())v.push_back(0);
        return v;
    }
};
int main(int argc,char**argv) {
    int N=argc>1?std::stoi(argv[1]):64;bool grouped=false,allmax=false;
    for(int i=2;i<argc;i++) {
        std::string a=argv[i];if(a=="--grouped")grouped=true;else if(a=="--max")allmax=true;else return 2;
    }
    if(N<0||N>1000)return 2;
    Solver s(N,grouped);s.kernels();s.aggregate();Z total=1;int lc=0,uni=0;
    for(int n=0;n<=N;n++) {
        auto p=s.decode(s.T[n].back());if(n)total*=2*n-1;
        Z mass=0;for(auto& x:p)mass+=x;assert(mass==total&&int(p.size())==n+1);
        bool conc=true,un=true,down=false;
        for(int k=1;k<n;k++) {
            if(p[k]*p[k]<p[k-1]*p[k+1])conc=false;
            if(p[k]>p[k+1])down=true;else if(p[k]<p[k+1]&&down)un=false;
        }
        lc+=conc;uni+=un;std::cout<<"ROW "<<n;for(auto&x:p)std::cout<<" "<<x;std::cout<<"\n";
        if(allmax)for(int m=1;m<=n;m++) {
            std::cout<<"MAX "<<n<<" "<<m;
            for(auto& x:s.decode(s.T[n][m]))std::cout<<" "<<x;
            std::cout<<"\n";
        }
    }
    std::cerr<<"PASS totals; LC rows="<<lc<<" unimodal rows="<<uni<<" / "<<N+1<<"\n";
    return 0;
}
