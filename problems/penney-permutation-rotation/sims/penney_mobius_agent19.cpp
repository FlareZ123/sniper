// Independent exact certificate for Penney permutation game.
// g++ -O3 -std=c++17 penney_mobius_agent19.cpp -o penney_mobius
// short K [start end]; long K h < candidates; minimax K h < pairs
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Z=boost::multiprecision::cpp_int;
using U=uint32_t;using L=long long;using I=__int128_t;
int K;
L fac64[21];
vector<Z> fac(41);
struct Pattern{array<int,7> rank{},order{};array<U,7> prefix{},suffix{};};
vector<Pattern> P;
U code(const array<int,7>&a,int s,int n){
    U z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)z=(z<<1)|(a[s+i]<a[s+j]);return z;
}
void setup(int k){
    K=k;assert(3<=K&&K<=7);fac64[0]=1;fac[0]=1;
    for(int i=1;i<=40;i++){fac[i]=fac[i-1]*i;if(i<=20)fac64[i]=fac64[i-1]*i;}
    Pattern p;iota(p.rank.begin(),p.rank.begin()+K,0);
    do{
        iota(p.order.begin(),p.order.begin()+K,0);
        sort(p.order.begin(),p.order.begin()+K,[&](int i,int j){return p.rank[i]<p.rank[j];});
        for(int d=1;d<K;d++){p.prefix[d]=code(p.rank,0,K-d);p.suffix[d]=code(p.rank,d,K-d);}
        P.push_back(p);
    }while(next_permutation(p.rank.begin(),p.rank.begin()+K));
}
bool compatible(int x,int y,int d){return P[x].suffix[d]==P[y].prefix[d];}
int id(array<int,7> a){auto it=lower_bound(P.begin(),P.end(),a,[](auto const&p,auto const&v){return p.rank<v;});assert(it!=P.end()&&it->rank==a);return it-P.begin();}
int predecessor(int a,int r){auto v=P[a].rank;int end=v[K-1];for(int i=K-1;i>0;i--){int t=v[i-1]-(v[i-1]>end);v[i]=t+(t>=r);}v[0]=r;return id(v);}
int rotation(int a){auto v=P[a].rank;rotate(v.begin(),v.begin()+K-1,v.begin()+K);return id(v);}
int alt(int a){auto v=P[a].rank;bool up=true,down=true;for(int i=0;i<K;i++){int t=(i%2==0?i/2:K/2+1+i/2);up&=v[i]==t;down&=v[i]==K-1-t;}return K%2&&(up||down);}
int monoexception(int a){auto v=P[a].rank;bool up=true,down=true;for(int i=0;i<K;i++){int t=(i+1)%K;up&=v[i]==t;down&=v[i]==K-1-t;}return up||down;}
bool exceptional(int a){return alt(a)||monoexception(a);}
// All endpoint orders are interleavings of two chains, placing a shared
// vertex only when it is next in BOTH chains. Direct recursion; no gap counts.
struct Merge {
    int d,x,y,A,B;array<int,15> val{};
    array<array<int,8>,8> memo{};
    vector<pair<int,int>> tests;
    int pure(int i,int j){
        if(i==K&&j==K)return 1;
        int &v=memo[i][j];if(v>=0)return v;v=0;
        int a=(i<K?P[x].order[i]:-1),b=(j<K?d+P[y].order[j]:-1);
        if(a>=0&&a==b)return v=pure(i+1,j+1);
        if(a>=0&&a<d)v+=pure(i+1,j);
        if(b>=K)v+=pure(i,j+1);
        return v;
    }
    bool hit(int t,int p){auto const&o=P[p].order;for(int j=1;j<K;j++)if(val[t+o[j-1]]>val[t+o[j]])return false;return true;}
    int clean(int i,int j,int rank){
        if(i==K&&j==K){for(auto [t,p]:tests)if(hit(t,p))return 0;return 1;}
        int a=(i<K?P[x].order[i]:-1),b=(j<K?d+P[y].order[j]:-1),z=0;
        if(a>=0&&a==b){val[a]=rank;return clean(i+1,j+1,rank+1);}
        if(a>=0&&a<d){val[a]=rank;z+=clean(i+1,j,rank+1);}
        if(b>=K){val[b]=rank;z+=clean(i,j+1,rank+1);}
        return z;
    }
    int count(int xx,int yy,int dd,int aa,int bb){
        x=xx;y=yy;d=dd;A=aa;B=bb;
        if(!compatible(x,y,d))return 0;
        for(int t=1;t<d;t++)for(int z:{A,B})if(compatible(x,z,t)&&compatible(z,y,d-t))tests.push_back({t,z});
        if(tests.empty()){for(auto &row:memo)row.fill(-1);return pure(0,0);}
        return clean(0,0,0);
    }
};
pair<L,L> short_counts(int a,int b){L pa=0,pb=0;for(int d=1;d<K;d++)for(int x:{a,b})for(int y:{a,b}){
    L n=Merge().count(x,y,d,a,b);L v=n*(fac64[2*K-1]/fac64[K+d]);(y==a?pa:pb)+=v;}return {pa,pb};}
template<class N>struct Rat{N n,d;};
bool lessrat(Rat<L>a,Rat<L>b){return I(a.n)*b.d<I(b.n)*a.d;}
bool lessrat(Rat<Z> const&a,Rat<Z> const&b){return a.n*b.d<b.n*a.d;}
template<class N>pair<Rat<N>,Rat<N>> interval(N D,N V,N E){
    if(V<=E)return {{-1,1},{1,1}};
    N dl=D-E,dh=D+E;
    Rat<N> lo{dl,V+(dl>=0?E:-E)},hi{dh,V+(dh>=0?-E:E)};
    if(lessrat(lo,Rat<N>{-1,1}))lo={-1,1};if(lessrat(Rat<N>{1,1},hi))hi={1,1};
    return {lo,hi};
}
pair<Rat<L>,Rat<L>> short_interval(int a,int b){auto [pa,pb]=short_counts(a,b);L M=fac64[2*K-1]/fac64[K],den=fac64[K]-2*(K-1);return interval<L>((pa-pb)*den,(2*M-pa-pb)*den,8*(K-1)*M);}
// Exact crossing event. Its Boolean-lattice Mobius transform depends only
// on allowed start positions and gap K, not on permutations.
vector<int> crossing_coeff(int h){
    int m=h+K-1;vector<int> c(1<<m);
    for(U s=1;s<c.size();s+=2){int last=0;for(int i=1;i<m;i++)if((s>>i)&1){if(i-last>=K)break;last=i;if(i>=h){c[s]=1;break;}}}
    for(int i=0;i<m;i++)for(U s=0;s<c.size();s++)if(s&(1u<<i))c[s]-=c[s^(1u<<i)];
    // Disconnected marked sets have zero Mobius coefficient.
    for(U s=0;s<c.size();s++)if(c[s]){assert(s&1);int last=0;for(int i=1;i<m;i++)if((s>>i)&1){assert(i-last<K);last=i;}}
    return c;
}
struct Extensions{
    array<U,24> const& pred;int n;U full;unordered_map<U,uint64_t> memo;
    Extensions(array<U,24> const&p,int nn):pred(p),n(nn),full((1u<<n)-1){memo.reserve(64);}
    uint64_t count(U done){
        if(done==full)return 1;
        auto it=memo.find(done);if(it!=memo.end())return it->second;
        uint64_t z=0;U todo=full^done;
        while(todo){U bit=todo&-todo;todo-=bit;int i=__builtin_ctz(bit);if(!(pred[i]&~done))z+=count(done|bit);}
        return memo.emplace(done,z).first->second;
    }
};
// Add only immediate chain edges. A compatible new window attaches a chain
// along a totally ordered suffix of the previous window, so no cycle can arise.
void attach(array<U,24>&pred,int pos,int p){auto const&o=P[p].order;for(int i=1;i<K;i++)pred[pos+o[i]]|=1u<<(pos+o[i-1]);}
struct LongCertificate{
    int a,b,h,R,M;vector<int> coeff;Z ca=0,cb=0,cross=0;uint64_t paths=0;
    void dfs(int d,int last,U starts,int sign,array<U,24> const&pred){
        uint64_t count=0;if(d){count=Extensions(pred,K+d).count(0);assert(count>0);paths++;Z v=Z(count)*(fac[M]/fac[K+d]);(last==a?ca:cb)+=sign*v;
            if(starts<coeff.size()&&coeff[starts])cross+=coeff[starts]*v;}
        for(int e=1;e<K&&d+e<R;e++)for(int next:{a,b})if(compatible(last,next,e)){
            auto pp=pred;attach(pp,d+e,next);dfs(d+e,next,starts|(1u<<(d+e)),-sign,pp);
        }
    }
    pair<Rat<Z>,Rat<Z>> run(int aa,int bb,int hh){
        a=aa;b=bb;h=hh;R=h+2*K-2;M=K+R-1;assert(M<=20&&R<24);coeff=crossing_coeff(h);
        for(int x:{a,b}){array<U,24> pred{};attach(pred,0,x);dfs(0,x,1,-1,pred);}
        assert(cross>=0&&cross*fac[K]<=2*fac[M]);
        Z den=fac[K]-2*(K-1),D=fac[K]*(ca-cb)*den,V=(2*fac[M]-fac[K]*(ca+cb))*den,E=2*(2*K-2)*fac[K]*cross;
        return interval<Z>(D,V,E);
    }
};
template<class N>int selectrow(vector<pair<int,pair<Rat<N>,Rat<N>>>> const&rows,vector<int>&survive){Rat<N> low{-1,1};for(auto const&r:rows)if(lessrat(low,r.second.first))low=r.second.first;for(auto const&r:rows)if(!lessrat(r.second.second,low))survive.push_back(r.first);return survive.size()==1?survive[0]:-1;}
void short_main(int lo,int hi){
    long long pairs=0;int solved=0,total=0;
    for(int a=lo;a<(int)P.size()/2&&a<hi;a++){
        vector<int> candidates;
        if(K==7&&!exceptional(a)){for(int r=0;r<K;r++){int b=predecessor(a,r);if(b!=a)candidates.push_back(b);}}
        else for(int b=0;b<(int)P.size();b++)if(b!=a)candidates.push_back(b);
        vector<pair<int,pair<Rat<L>,Rat<L>>>> rows;for(int b:candidates)rows.push_back({b,short_interval(a,b)});
        vector<int> s;int best=selectrow(rows,s);total++;pairs+=candidates.size();
        if(best>=0){solved++;cout<<"S "<<a<<" "<<best<<"\n";}else{cout<<"U "<<a;for(int b:s)cout<<" "<<b;cout<<"\n";}
    }
    cerr<<"short k="<<K<<" reps="<<total<<" pairs="<<pairs<<" solved="<<solved<<"\n";
}
void long_main(int h){string line;uint64_t paths=0,pairs=0;int total=0,solved=0;
    while(getline(cin,line)){istringstream ss(line);char tag;int a,b;if(!(ss>>tag>>a))continue;vector<int> c;
        if(tag=='A'){for(int b=0;b<(int)P.size();b++)if(b!=a)c.push_back(b);}else{assert(tag=='U');while(ss>>b)c.push_back(b);}
        vector<pair<int,pair<Rat<Z>,Rat<Z>>>> rows;for(int b:c){LongCertificate cert;auto res=cert.run(a,b,h);paths+=cert.paths;rows.push_back({b,res});}
        vector<int>s;int best=selectrow(rows,s);total++;pairs+=c.size();if(best>=0){solved++;cout<<"S "<<a<<" "<<best<<"\n";}else{cout<<"U "<<a;for(int b:s)cout<<" "<<b;cout<<"\n";}cout.flush();
    }
    cerr<<"long k="<<K<<" h="<<h<<" reps="<<total<<" pairs="<<pairs<<" solved="<<solved<<" paths="<<paths<<"\n";
}
void k3(){int N=40;for(int a=0;a<3;a++){
    array<Z,6>lo{},hi{};
    for(int b=0;b<6;b++)if(a!=b){vector<Z> state(4);state[1]=state[2]=1;Z won=0;
        for(int n=2;n<N;n++){
            vector<Z> next((n+1)*(n+1));
            for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(state[i*n+j]!=0)for(int r=0;r<=n;r++){
                int x=i+(i>=r),y=j+(j>=r);array<int,7> v{};v[0]=(x>y)+(x>r);v[1]=(y>x)+(y>r);v[2]=(r>x)+(r>y);int t=id(v);
                if(t==b)won+=state[i*n+j]*(fac[N]/fac[n+1]);else if(t!=a)next[y*(n+1)+r]+=state[i*n+j];
            }state=move(next);
        }
        Z remaining=0;for(auto&s:state)remaining+=s;lo[b]=won;hi[b]=won+remaining;
        cout<<"I "<<a<<" "<<b<<" "<<won<<" "<<won+remaining<<" "<<fac[N]<<"\n";
    }
    int best=-1;for(int b=0;b<6;b++)if(b!=a){bool ok=true;for(int c=0;c<6;c++)if(c!=a&&c!=b&&lo[b]<=hi[c])ok=false;if(ok){assert(best<0);best=b;}}assert(best>=0);cout<<"S "<<a<<" "<<best<<"\n";
}}
void min_main(int h){int a,b;while(cin>>a>>b){pair<Rat<Z>,Rat<Z>> q;if(h==0){auto [l,u]=short_interval(a,b);q={{l.n,l.d},{u.n,u.d}};}else{LongCertificate cert;q=cert.run(a,b,h);}cout<<a<<" "<<b<<" "<<q.first.n<<" "<<q.first.d<<" "<<q.second.n<<" "<<q.second.d<<"\n";}}
int main(int argc,char**argv){string mode=argv[1];setup(stoi(argv[2]));if(mode=="short")short_main(argc>3?stoi(argv[3]):0,argc>4?stoi(argv[4]):P.size()/2);else if(mode=="long")long_main(stoi(argv[3]));else if(mode=="k3")k3();else if(mode=="minimax")min_main(stoi(argv[3]));else assert(false);}
