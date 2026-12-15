// Exact counting kernel for HAMP C4.3. No random or floating-point arithmetic.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

using U = uint64_t;
using I = __int128_t;
int pop(U x) { return __builtin_popcountll(x); }
void require(bool b) { if (!b) std::abort(); }
U mask(int n) { require(0 <= n && n < 64); return (U(1) << n) - 1; }
U reverse_low(U x, int n) {
    U y=0;
    for (int i=0;i<n;++i) { y=(y<<1)|(x&1); x>>=1; }
    return y;
}
U sumset(U a,U b) {
    U s=0;
    for (U x=a;x;x&=x-1) s|=b<<__builtin_ctzll(x);
    return s;
}
std::string decimal(I x) {
    require(x>=0);
    if (!x) return "0";
    std::string s;
    while(x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

// Prefix fixes both endpoints to 1. Midzero masks describe the missing
// indices t<=s<h; they are valid when h<=2t (no free-free pair).
struct Prefix { U bits; int holes; std::vector<U> midzeros; };
std::vector<Prefix> prefixes(int n,int t,bool exact,int cap) {
    int h=n/2;
    U pm=mask(t),mid=mask(n-t)^pm;
    std::vector<U> rev(U(1)<<t);
    for(U b=0;b<=pm;++b)rev[b]=reverse_low(b,t);
    std::vector<Prefix> data;
    for(U a=1;a<=pm;a+=2)for(U b=1;b<=pm;b+=2) {
        U sums=sumset(a,b);
        int k=t-pop(sums&pm);
        if(k>cap)continue;
        U v=a|(rev[b]<<(n-t));
        std::vector<U> z;
        if(exact)for(int s=t;s<h;++s) {
            if((sums>>s)&1)continue;
            int d=n-1-s;
            z.push_back(((v<<d)|(v>>d))&mid);
        }
        data.push_back({v,k,std::move(z)});
    }
    return data;
}

// Coefficients of z^j in the count of independent completions with j
// holes in the common h-prefix. Each remaining possible hole means all
// bits in its zero mask are absent. Distinct indices remain distinct
// events even if their zero masks coincide.
template<class Counter>
std::array<int64_t,3> early_counts(const Prefix& p,U a,int cap,Counter count) {
    std::array<int64_t,3> by{};
    std::array<U,32> zlist{};int m=0,k=p.holes;
    for(U z:p.midzeros) {
        z&=a;
        if(!z)++k; else zlist[m++]=z;
    }
    if(k>cap)return by;
    auto dfs=[&](auto&& self,int i,int size,U z)->void {
        if(i<m) {
            self(self,i+1,size,z);
            self(self,i+1,size+1,z|zlist[i]);
            return;
        }
        int64_t w=count(a&~z),ch=1;
        for(int j=0;j<=cap-k&&j<=size;++j) {
            by[k+j]+=((size-j)&1?-1:1)*ch*w;
            ch=ch*(size-j)/(j+1);
        }
    };
    dfs(dfs,0,0,0);
    int64_t total=0;
    for(auto x:by) { require(x>=0);total+=x; }
    require(U(total)<=count(a));
    return by;
}

void finite(int n,int t,const std::string& mode) {
    int h=n/2,mn=n-2*t;
    bool exact=mode!="prefix",pair=mode=="pair";
    require(4<=n&&n<=53&&1<=t&&t<=h&&t<=11);
    if(exact)require(h<=2*t&&n<=45);
    if(pair)require(mn<=22&&n<=41);
    U pm=mask(t),mid=mask(n-t)^pm;
    auto data=prefixes(n,t,exact,pair?1:2);
    U totals[3]={},best[3]={};
    // Single-difference graphs are disjoint paths. An induced path of
    // length j vertices has Fib(j+2) independent sets.
    U fib[64]={0,1},powers[64][64]={};
    for(int i=2;i<64;++i)fib[i]=fib[i-1]+fib[i-2];
    for(int j=1;j<=mn;++j) {
        powers[j][0]=1;
        for(int e=1;e*j<=mn;++e)powers[j][e]=powers[j][e-1]*fib[j+2];
    }
    for(int d=1;d<n-h;++d) {
        if(!pair) {
            U by_d[3]={};
            auto count=[&](U a)->U {
                if(d>=mn)return U(1)<<pop(a);
                if(2*d>=mn) {
                    int e=pop(a&(a<<d));
                    return powers[2][e]<<(pop(a)-2*e);
                }
                U cnt=1,starts=a&~(a<<d);
                int prev=pop(starts),j=1;
                while(prev) {
                    starts=(starts<<d)&a;
                    int next=pop(starts);
                    cnt*=powers[j][prev-next];
                    prev=next;++j;
                }
                return cnt;
            };
            for(auto const& p:data) {
                U v=p.bits;
                if(v&(v<<d))continue;
                U a=mid&~((v<<d)|(v>>d));
                if(!exact) {
                    U cnt=count(a);
                    for(int j=p.holes;j<=2;++j)by_d[j]+=cnt;
                } else {
                    auto by=early_counts(p,a,2,count);
                    for(int j=0;j<3;++j)by_d[j]+=by[j];
                }
            }
            for(int j=0;j<3;++j) {
                totals[j]+=by_d[j];best[j]=std::max(best[j],by_d[j]);
            }
        } else for(int e=d+1;e<n-h;++e) {
            // Pair of differences: independent-set deletion recurrence
            // on the middle induced graph; memo indexed by local mask.
            U adj[64]={};
            for(int i=0;i<mn;++i)for(int f:{d,e}) {
                if(i+f<mn)adj[i]|=U(1)<<(i+f);
                if(i-f>=0)adj[i]|=U(1)<<(i-f);
            }
            std::vector<int> memo(U(1)<<mn,-1);memo[0]=1;
            auto rec=[&](auto&& self,U a)->int {
                int& z=memo[a];if(z>=0)return z;
                int i=__builtin_ctzll(a);U m=a&(a-1);
                z=self(self,m)+self(self,m&~adj[i]);return z;
            };
            auto count=[&](U a)->U { return rec(rec,a>>t); };
            for(auto const& p:data) {
                U v=p.bits;
                if((v&(v<<d))||(v&(v<<e)))continue;
                U a=mid&~((v<<d)|(v>>d)|(v<<e)|(v>>e));
                auto by=early_counts(p,a,1,count);
                for(int j=0;j<2;++j)totals[j]+=by[j];
            }
        }
    }
    int cap=pair?1:2;
    for(int j=0;j<=cap;++j)std::cout<<totals[j]<<" ";
    if(mode=="single")for(U x:best)std::cout<<x<<" ";
    std::cout<<"\n";
}

// Independent infinite fringes. For missing u, forbidden pairs are a
// matching. Once prefix bits and extra zeros are fixed, each pair has
// 3, 2, 1 or 0 allowed completions, according to its free/fixed endpoints.
// Rows carry raw counts on arrays [0,u], both zeros anchored.
void infinite(int h,int t,bool exact) {
    require(1<=t&&t<=h&&t<=11&&h<=26);
    if(exact)require(h<=2*t&&h<=22);
    int end=exact?2*h-1:std::max(h,2*t-1),cap=exact?2:3;
    U pm=mask(t),pmr=reverse_low(pm,h);
    std::vector<std::array<I,4>> totals(end-h+1);
    I pow3[64]={1};
    for(int j=1;j<=end+1;++j)pow3[j]=pow3[j-1]*3;
    for(U a=1;a<=pm;a+=2)for(U b=1;b<=pm;b+=2) {
        U sums=sumset(a,b),br=reverse_low(b,h);
        int k=t-pop(sums&pm);
        if(k>cap)continue;
        std::array<U,32> L{},R{};int m=0;
        if(exact)for(int s=t;s<h;++s) {
            if((sums>>s)&1)continue;
            U zl=0,zr=0;
            for(int i=0;i<t;++i)if(s-i>=t) {
                if((b>>i)&1)zl|=U(1)<<(s-i);
                if((a>>i)&1)zr|=U(1)<<(s-i);
            }
            if(!(zl|zr))++k;
            else {L[m]=zl;R[m]=reverse_low(zr,h);++m;}
        }
        if(k>cap)continue;
        std::array<std::array<I,4>,32> coeffs{};
        auto dfs=[&](auto&& self,int i,int size,U zl,U zr)->void {
            if(i<m) {
                self(self,i+1,size,zl,zr);
                self(self,i+1,size+1,zl|L[i],zr|R[i]);
                return;
            }
            U lf=pm|zl,rf=pmr|zr;
            for(int u=h;u<=end;++u) {
                int sh=u+1-h;
                U rs=br<<sh,rfs=rf<<sh;
                if(a&rs)continue;
                int both=pop(mask(u+1)&~(lf|rfs));
                int one=pop((lf^rfs)&~(a|rs));
                I w=pow3[both]<<one;
                if(!exact) {
                    for(int j=k;j<=cap;++j)coeffs[u-h][j]+=w;
                } else {
                    int ch=1;
                    for(int j=0;j<=cap-k&&j<=size;++j) {
                        coeffs[u-h][k+j]+=((size-j)&1?-1:1)*ch*w;
                        ch=ch*(size-j)/(j+1);
                    }
                }
            }
        };
        dfs(dfs,0,0,0,0);
        for(int u=h;u<=end;++u)for(int j=0;j<=cap;++j) {
            require(coeffs[u-h][j]>=0);
            totals[u-h][j]+=coeffs[u-h][j];
        }
    }
    for(int u=h;u<=end;++u) {
        std::cout<<u;
        for(int j=0;j<=cap;++j)std::cout<<" "<<decimal(totals[u-h][j]);
        std::cout<<"\n";
    }
}

int main(int argc,char** argv) {
    require(argc==4);
    std::string mode=argv[1];
    int n=std::stoi(argv[2]),t=std::stoi(argv[3]);
    if(mode=="prefix"||mode=="single"||mode=="pair")finite(n,t,mode);
    else if(mode=="simpleinf"||mode=="exactinf")infinite(n,t,mode=="exactinf");
    else return 2;
}
