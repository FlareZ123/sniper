// Complete all-length balanced rank-three sample-sum entropy certificate.
// C++17 + GMP. All gate decisions and residual entropy comparisons are exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <gmpxx.h>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using V=array<int,3>; using U=uint64_t; using W=__uint128_t;
vector<V> cols;
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int det(V a,V b,V c){return dot(a,cross(b,c));}
V norm(V a){for(int x:a)if(x){if(x<0)for(int&i:a)i=-i;break;}return a;}
int idx(V a){a=norm(a);auto it=find(cols.begin(),cols.end(),a);assert(it!=cols.end());return int(it-cols.begin());}
vector<V> columns(int m){vector<V> cs;for(int i=0;i<13;i++)if(m>>i&1)cs.push_back(cols[i]);return cs;}
vector<vector<int>> dirs(int m){
    auto cs=columns(m);int n=int(cs.size()),D=0;V a{},b{},c{};
    for(int i=0;i<n&&!D;i++)for(int j=i+1;j<n&&!D;j++)for(int k=j+1;k<n&&!D;k++)
        if((D=det(cs[i],cs[j],cs[k]))){a=cs[i];b=cs[j];c=cs[k];}
    if(!D)return{};
    V A=cross(b,c),B=cross(c,a),CC=cross(a,b);vector<vector<int>> R;
    for(V y:cols){V x{};for(int i=0;i<3;i++)x[i]=y[0]*A[i]+y[1]*B[i]+y[2]*CC[i];
        vector<int>s;bool ok=true;for(V v:cs){int t=dot(x,v);if(t%D||abs(t)>abs(D)){ok=false;break;}s.push_back(t/D);}
        if(ok){for(int v:s)if(v){if(v<0)for(auto&u:s)u=-u;break;}R.push_back(s);}}
    sort(R.begin(),R.end());R.erase(unique(R.begin(),R.end()),R.end());assert(R.size()>=3&&R.size()<=13);return R;
}
struct Geo{int mask,m,N;vector<V>cs;vector<vector<int>>R;vector<int>supp;vector<tuple<int,int,int>>pairs;};
Geo getgeo(int mask){Geo G;G.mask=mask;G.cs=columns(mask);G.m=int(G.cs.size());G.R=dirs(mask);G.N=int(G.R.size());
    for(auto&v:G.R){int s=0;for(int i=0;i<G.m;i++)if(v[i])s|=1<<i;G.supp.push_back(s);}
    for(int i=0;i<G.N;i++)for(int j=0;j<G.N;j++)if(i!=j){int a=G.supp[i],b=G.supp[j];if(!(a&~b)||!(b&~a))continue;
        int sign=0;bool ok=true;for(int k=0;k<G.m;k++)if((a&b)>>k&1){int s=G.R[i][k]*G.R[j][k];if(sign&&s!=sign){ok=false;break;}sign=s;}
        if(ok)G.pairs.emplace_back(i,j,sign?4:8);}
    return G;
}
set<int> orbit(const Geo&G){set<int> orb;auto&R=G.R;int n=G.m,N=G.N;
    for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){
        bool independent=false;
        for(int a=0;a<n&&!independent;a++)for(int b=a+1;b<n&&!independent;b++)for(int c=b+1;c<n&&!independent;c++)
            if(det({R[i][a],R[j][a],R[k][a]},{R[i][b],R[j][b],R[k][b]},{R[i][c],R[j][c],R[k][c]}))independent=true;
        if(!independent)continue;array<int,3>perm{i,j,k};do{for(int signs=0;signs<8;signs++){
            int x=0;for(int q=0;q<n;q++){V v{};for(int z=0;z<3;z++)v[z]=R[perm[z]][q]*((signs>>z&1)?-1:1);x|=1<<idx(v);}
            assert(__builtin_popcount(unsigned(x))==n);orb.insert(x);
        }}while(next_permutation(perm.begin(),perm.end()));}
    assert(orb.count(G.mask));return orb;
}
bool split(const Geo&G){for(int i=0;i<G.N;i++){int a=G.supp[i];for(int j=0;j<G.N;j++)if(!(a&G.supp[j]))for(int k=j+1;k<G.N;k++)if(!(a&G.supp[k]))return true;}return false;}
U choose(int n,int k){if(k<0||k>n)return 0;k=min(k,n-k);W z=1;for(int i=1;i<=k;i++){z=z*(n-i+1)/i;assert(z<=UINT64_MAX);}return U(z);}
constexpr U SCALE=U(1)<<32;U fB[33],fC[33];
U ceildiv(U a,U b){return a/b+(a%b!=0);}
void init_gates(){for(int t=1;t<=32;t++){int s=max(2,t);fB[t]=ceildiv(SCALE*s*s,choose(2*s-2,s-1));fC[t]=ceildiv(SCALE*s*s,choose(2*s-1,s-1));}for(int t=1;t<32;t++){assert(fB[t]>=fB[t+1]);assert(fC[t]>=fC[t+1]);}}
const int primes[6]={2,3,5,7,11,13};using Ex=array<long,6>;
void factor_add(Ex&e,U x,long c){for(int j=0;j<6;j++)while(x%primes[j]==0){e[j]+=c;x/=primes[j];}assert(x==1);}
set<Ex> checked_exponents;U profiles=0,subsets=0,curvatures=0;int maxn=0;
void exact_profile(const Geo&G,const array<int,13>&h,const array<int,13>&a,int n){
    assert(n>=8&&n<=13);profiles++;
    vector<pair<unsigned,unsigned>>patterns;int shift=0;unsigned P[13]{},M[13]{};
    for(int i=0;i<G.m;i++){assert(a[i]>=0&&a[i]<=h[i]);P[i]=((1u<<a[i])-1)<<shift;M[i]=(((1u<<h[i])-1)<<shift)^P[i];shift+=h[i];}
    assert(shift==n);
    for(auto&v:G.R){unsigned p=0,m=0;for(int i=0;i<G.m;i++)if(v[i]>0){p|=P[i];m|=M[i];}else if(v[i]<0){p|=M[i];m|=P[i];}assert(__builtin_popcount(p)==__builtin_popcount(m));patterns.emplace_back(p,m);}
    U hist[14][9]{};for(unsigned S=0;S<(1u<<n);S++){int m=1;for(auto[p,q]:patterns){unsigned z=S&(p|q);m+=z==p||z==q;}assert(m<=8);hist[__builtin_popcount(S)][m]++;subsets++;}
    U C[14];for(int k=0;k<=n;k++){C[k]=choose(n,k);U count=0;for(int j=1;j<=8;j++){count+=hist[k][j];assert(hist[k][j]==hist[n-k][j]);}assert(count==C[k]);}
    for(int k=1;k<=n/2;k++){
        U L=lcm(lcm(C[k-1],C[k]),C[k+1]);assert(L<=27720);Ex e{};
        factor_add(e,C[k],long(2*L));factor_add(e,C[k-1],-long(L));factor_add(e,C[k+1],-long(L));
        for(int j=2;j<=8;j++){
            long q=long(L/C[k-1]*hist[k-1][j])+long(L/C[k+1]*hist[k+1][j])-long(2*(L/C[k])*hist[k][j]);factor_add(e,j,q);}
        curvatures++;
        if(checked_exponents.insert(e).second){mpz_class lhs=1,rhs=1,z;for(int j=0;j<6;j++)if(e[j]){mpz_ui_pow_ui(z.get_mpz_t(),primes[j],e[j]>0?e[j]:-e[j]);if(e[j]>0)lhs*=z;else rhs*=z;}if(!(lhs>rhs)){cerr<<"FAIL mask="<<G.mask<<" n="<<n<<" k="<<k<<"\n";abort();}}
    }
}
void sign_profiles(const Geo&G,const array<int,13>&h,int n){array<int,13>a{};function<void(int,V)> rec=[&](int i,V v){if(i==G.m){if(v==V{0,0,0})exact_profile(G,h,a,n);return;}
    for(a[i]=0;a[i]<=h[i];a[i]++){V w=v;for(int j=0;j<3;j++)w[j]+=(2*a[i]-h[i])*G.cs[i][j];rec(i+1,w);}};rec(0,{0,0,0});}
U fail=0,visits=0,even=0,splits=0,passes=0;
void cover(const Geo&G){if(split(G)){splits++;return;}int m=G.m,N=G.N;U start=0;for(int i=0;i<m;i++)start|=U(1)<<(4*i);unordered_set<U>seen{start};vector<U>todo{start};
    while(!todo.empty()){U x=todo.back();todo.pop_back();visits++;array<int,13>h{},t{};int n=0;
        for(int i=0;i<m;i++){h[i]=(x>>(4*i))&15;assert(h[i]>0);n+=h[i];}
        bool allEven=true;U B=0,C=0;for(int i=0;i<N;i++){int H=0;for(int j=0;j<m;j++)if(G.supp[i]>>j&1)H+=h[j];if(H&1)allEven=false;t[i]=(H+1)/2;B+=fB[min(32,t[i])];}
        for(auto[i,j,z]:G.pairs)C+=z*fC[min(32,max(t[i],t[j]))];
        if(W(n+2)*(W(28)*B+W(3)*C)<W(40)*SCALE*n*(n-1)){passes++;continue;}
        fail++;maxn=max(maxn,n);if(allEven&&n>=8){even++;sign_profiles(G,h,n);}
        for(int i=0;i<m;i++){assert(h[i]<15);U y=x+(U(1)<<(4*i));if(seen.insert(y).second)todo.push_back(y);}
    }
}
int main(){for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){V v{a,b,c};if(v!=V{0,0,0}&&norm(v)==v)cols.push_back(v);}assert(cols.size()==13);init_gates();vector<bool>seen(1<<13);int classes=0,covered=0,rankless=0;
    for(int mask=0;mask<1<<13;mask++){if(seen[mask])continue;auto G=getgeo(mask);if(!G.N){rankless++;seen[mask]=true;continue;}auto orb=orbit(G);for(int x:orb){assert(!seen[x]);seen[x]=true;}classes++;covered+=orb.size();cover(G);}
    assert(all_of(seen.begin(),seen.end(),[](bool x){return x;}));assert(classes==344&&covered==8051&&rankless==141&&splits==4);
    assert(fail==5467&&even==823&&maxn==13&&profiles==4619);assert(visits==fail+passes);
    cout<<"PASS rank-three slice: classes "<<classes<<" covered masks "<<covered<<" split "<<splits<<" visits "<<visits<<" pass "<<passes<<" fail "<<fail<<" max fail n "<<maxn<<" even>=8 "<<even<<" signed profiles "<<profiles<<" subsets "<<subsets<<" exact curvatures "<<curvatures<<" distinct integer comparisons "<<checked_exponents.size()<<"\n";
}
