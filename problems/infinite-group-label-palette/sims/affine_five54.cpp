// Exact finite affine-profile closure for five-L2 expanded 2-trees.
// g++ -O3 -std=c++20 affine_five54.cpp -o affine_five54
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using V=array<int,3>;
struct Type {int f,g,d,M,boost,begin,end,A,B;};
// Actual degree d+M*t, actual profile p+step*q*t (cyclic bulk order).
struct Aff {V p,q;int step;};
struct State {int t;Aff p;};
vector<Type>T;vector<State>S;
vector<Mask>out,in;
int K;
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
int gvec(V v){return gcd(gcd(v[0],v[1]),v[2]);}
V minusv(V a,V b){return {a[0]-b[0],a[1]-b[1],a[2]-b[2]};}
V rotate(V a){return {a[2],a[0],a[1]};}
bool zero_mod(V a,int p){return a[0]%p==0&&a[1]%p==0&&a[2]%p==0;}
// Sound sufficient certificate for every pair of integer parameters. No samples.
bool robust(Aff a,Aff b){
    V c=minusv(a.p,b.p);bool av=a.step!=0,bv=b.step!=0;
    if(!av&&!bv)return gvec(c)==1;
    V n=cross(a.q,b.q);bool indep=av&&bv&&gvec(n)!=0;
    int g=indep?abs(dot(n,c)):gvec(cross(c,av?a.q:b.q));
    if(g==0)return false;
    if(g==1)return true;
    for(int p=2;p<=g;p++)if(g%p==0){
        while(g%p==0)g/=p;
        bool aa=a.step%p!=0,bb=b.step%p!=0;
        if(!aa&&!bb){if(zero_mod(c,p))return false;}
        else if(aa&&bb&&indep)return false; // conservative, never accepts this case
        else if(zero_mod(cross(c,aa?a.q:b.q),p))return false;
    }
    return true;
}
bool local(Aff a){for(auto [i,j]:array<pair<int,int>,5>{{{0,0},{1,0},{2,0},{0,1},{0,2}}})if(!robust(a,{{2-i-j,i,j},{0,0,0},0}))return false;return robust(a,{{1,0,0},{0,0,0},0});}
bool compatible(Aff a,Aff b){b.p=rotate(b.p);b.q=rotate(b.q);return robust(a,b);}
bool low(Type t){return t.f==1&&t.g==1;}
int geom(Type t){return (t.f-1)*3+t.g-1;}
bool pairtypes(int u,int v){Type a=T[u],b=T[v];if(low(a)&&low(b))return false;if(a.f==1&&b.f<a.g)return false;if(b.g==1&&a.g<b.f)return false;return true;}
bool triangletypes(int u,int v,int w){
    Type a=T[u],b=T[v],c=T[w];if(!pairtypes(u,v)||!pairtypes(v,w)||!pairtypes(w,u))return false;
    if(a.f==1&&b.g==1&&!low(c))return false;
    if(b.f==1&&c.g==1&&!low(a))return false;
    if(c.f==1&&a.g==1&&!low(b))return false;
    return true;
}
int idx(Mask b){uint64_t lo=(uint64_t)b;return lo?countr_zero(lo):64+countr_zero((uint64_t)(b>>64));}
int pop(Mask b){return popcount((uint64_t)b)+popcount((uint64_t)(b>>64));}
Mask& O(int i,int v){return out[(size_t)i*K+v];}
Mask& I(int i,int v){return in[(size_t)i*K+v];}

bool init(int den){
    for(int f=1;f<=3;f++)for(int g=1;g<=3;g++){
        bool exact=(f<3&&g<3);int lo=exact?5*(f+g):0,hi=exact?31:29;
        for(int d=lo;d<=hi;d++)T.push_back({f,g,d,exact?0:30,0,0,0,min(5*f,13),min(5*g,13)});
        if(exact)for(int d=0;d<30*den;d++){
            int dmin=d<32?d+30*den:d,bigcap=den==2?13:min(13,dmin/4+2);
            T.push_back({f,g,d,30*den,1,0,0,bigcap,min(5*g,13)});
            T.push_back({f,g,d,30*den,2,0,0,min(5*f,13),bigcap});
        }
    }
    K=T.size();int maxstates=0;
    for(int t=0;t<K;t++){
        auto&u=T[t];u.begin=S.size();
        auto add=[&](Aff p){
            // Quarter-mode boost may switch a direct leaf to the large marker.
            if(local(p)&&(den==2||!u.boost||robust(p,{{0,int(u.boost==1),int(u.boost==2)},{0,0,0},0})))S.push_back({t,p});
        };
        for(int a=1;a<=u.A;a++)for(int b=1;b<=u.B;b++)add({{u.d-a-b,a,b},{1,0,0},u.M});
        if(u.boost){
            int lo=den==2?1-u.d%2:-5,hi=den==2?5:2;
            for(int offset=lo;offset<=hi;offset++)for(int sm=1;sm<=min(5,u.boost==1?u.B:u.A);sm++){
                int large=den==2?u.d/2-1-offset:(u.d+2)/4-1+offset;
                int a=u.boost==1?large:sm,b=u.boost==2?large:sm;
                add({{u.d-a-b,a,b},{den-1,int(u.boost==1),int(u.boost==2)},u.M/den});
            }
        }
        u.end=S.size();maxstates=max(maxstates,u.end-u.begin);
        if(u.end==u.begin||u.end-u.begin>128){cerr<<"invalid type domain "<<t<<"\n";return false;}
    }
    int n=S.size();cerr<<"types="<<K<<" states="<<n<<" max="<<maxstates<<"\n";
    // Child-type constraints depend only on the two truncated color degrees.
    vector<int>rep(9,-1);for(int u=0;u<K;u++)rep[geom(T[u])]=u;
    vector<vector<int>>children(81);
    for(int gu=0;gu<9;gu++)for(int gv=0;gv<9;gv++){
        int u=rep[gu],v=rep[gv];if(pairtypes(u,v)&&T[u].g>=2&&T[v].f>=2){auto&cs=children[gu*9+gv];for(int w=0;w<K;w++)if(triangletypes(u,v,w))cs.push_back(w);sort(cs.begin(),cs.end(),[&](int a,int b){return T[a].end-T[a].begin<T[b].end-T[b].begin;});}
    }
    auto ch=[&](int u,int v)->const vector<int>&{return children[geom(T[u])*9+geom(T[v])];};
    // Exact arithmetic profiles may recur across distinct geometric types.
    map<tuple<V,V,int>,int>uniq;vector<Aff>U;vector<int>sid(n);
    for(int i=0;i<n;i++){auto p=S[i].p;auto key=make_tuple(p.p,p.q,p.step);auto it=uniq.find(key);if(it==uniq.end()){int j=U.size();uniq[key]=j;U.push_back(p);sid[i]=j;}else sid[i]=it->second;}
    int un=U.size(),words=(un+63)/64;cerr<<"unique arithmetic="<<un<<"\n";
    vector<uint64_t>compat((size_t)un*words),revcompat((size_t)un*words);
    for(int i=0;i<un;i++)for(int j=0;j<un;j++)if(compatible(U[i],U[j])){compat[(size_t)i*words+j/64]|=1ull<<(j%64);revcompat[(size_t)j*words+i/64]|=1ull<<(i%64);}
    vector<Mask>couts((size_t)un*K),cins((size_t)un*K);
    for(int i=0;i<un;i++)for(int v=0;v<K;v++){Mask a=0,b=0;for(int j=T[v].begin;j<T[v].end;j++){int q=sid[j];if((compat[(size_t)i*words+q/64]>>(q%64))&1)a|=Mask(1)<<(j-T[v].begin);if((revcompat[(size_t)i*words+q/64]>>(q%64))&1)b|=Mask(1)<<(j-T[v].begin);}couts[(size_t)i*K+v]=a;cins[(size_t)i*K+v]=b;}
    compat.clear();compat.shrink_to_fit();revcompat.clear();revcompat.shrink_to_fit();
    out.resize((size_t)n*K);in.resize((size_t)n*K);long long edges=0,rootedges=0;
    for(int u=0;u<K;u++)for(int v=0;v<K;v++)if(pairtypes(u,v)||(low(T[u])&&low(T[v]))){
        bool rt=low(T[u])&&low(T[v]);
        for(int i=T[u].begin;i<T[u].end;i++){Mask a=couts[(size_t)sid[i]*K+v];O(i,v)=a;(rt?rootedges:edges)+=pop(a);}
        for(int j=T[v].begin;j<T[v].end;j++)I(j,u)=cins[(size_t)sid[j]*K+u];
    }
    couts.clear();couts.shrink_to_fit();cins.clear();cins.shrink_to_fit();
    cerr<<"initial edges="<<edges<<" rootedges="<<rootedges<<"\n";
    int rounds=0;while(true){long long removed=0;
        for(int u=0;u<K;u++)for(int v=0;v<K;v++){
            auto&cs=ch(u,v);if(cs.empty())continue;
            for(int i=T[u].begin;i<T[u].end;i++){
                auto &e=O(i,v);Mask bits=e;while(bits){int j0=idx(bits);Mask b=Mask(1)<<j0;bits^=b;int j=T[v].begin+j0;
                    for(int w:cs)if(!(O(j,w)&I(i,w))){e^=b;I(j,u)^=Mask(1)<<(i-T[u].begin);removed++;break;}
                }
            }
        }
        edges-=removed;cerr<<"round="<<++rounds<<" removed="<<removed<<" remain="<<edges<<"\n";
        if(!removed)break; // complete exhaustive pass with no missing witness
    }
    int missing=0,required=0;long long required3=0,missing3=0;
    for(int u=0;u<K;u++)for(int v=0;v<K;v++)if(!ch(u,v).empty()){
        required++;bool ok=false;for(int i=T[u].begin;i<T[u].end;i++)if(O(i,v)){ok=true;break;}
        required3+=ch(u,v).size();if(!ok){missing++;missing3+=ch(u,v).size();}
    }
    cerr<<"required="<<required<<" missing="<<missing<<" type triples="<<required3<<" missing="<<missing3<<"\n";
    vector<int>L;for(int u=0;u<K;u++)if(low(T[u]))L.push_back(u);
    long long all=0,bad=0;
    for(int u:L)for(int v:L)for(int w:L){all++;bool ok=false;
        for(int i=T[u].begin;i<T[u].end&&!ok;i++){Mask bits=O(i,v);while(bits){int j0=idx(bits);bits^=Mask(1)<<j0;int j=T[v].begin+j0;if(O(j,w)&I(i,w)){ok=true;break;}}}
        if(!ok)bad++;
    }
    cerr<<"triangle-only types="<<L.size()<<" triples="<<all<<" missing="<<bad<<"\n";
    return !missing&&!bad;
}

// Optional stream of exact input instances for constructive diagnostics:
// n, then n lines fcount gcount actual_degree boost (0/1/2),
// then n-3 parent pairs in insertion order. Output cyclic A,B for every hub.
int findtype(int f,int g,int d,int boost){f=min(f,3);g=min(g,3);
    for(int i=0;i<K;i++){auto t=T[i];if(t.f==f&&t.g==g&&t.boost==boost&&(t.M?d%t.M:d)==t.d)return i;}
    return -1;
}
void construct_stream(){
    int n;while(cin>>n){if(n==0)return;assert(n>=3);vector<int>types(n),d(n),bulk(n),state(n,-1);vector<pair<int,int>>parents(n);
        for(int i=0;i<n;i++){int f,g,b;cin>>f>>g>>d[i]>>b;types[i]=findtype(f,g,d[i],b);assert(types[i]>=0);}
        bulk[0]=0;bulk[1]=1;bulk[2]=2;
        for(int i=3;i<n;i++){auto&[u,v]=parents[i];cin>>u>>v;assert(0<=u&&u<i&&0<=v&&v<i&&bulk[u]!=bulk[v]);bulk[i]=3-bulk[u]-bulk[v];}
        bool rootok=false;int u=types[0],v=types[1],w=types[2];
        for(int i=T[u].begin;i<T[u].end&&!rootok;i++){Mask bits=O(i,v);while(bits){int j0=idx(bits);bits^=Mask(1)<<j0;int j=T[v].begin+j0;Mask W=O(j,w)&I(i,w);if(W){state[0]=i;state[1]=j;state[2]=T[w].begin+idx(W);rootok=true;break;}}}
        assert(rootok);
        for(int i=3;i<n;i++){auto [a,b]=parents[i];if((bulk[b]-bulk[a]+3)%3!=1)swap(a,b);int t=types[i];Mask W=O(state[b],t)&I(state[a],t);assert(W);state[i]=T[t].begin+idx(W);}
        for(int i=0;i<n;i++){auto t=T[types[i]];auto p=S[state[i]].p;int x=t.M?(d[i]-t.d)/t.M:0;int A=p.p[1]+p.step*p.q[1]*x,B=p.p[2]+p.step*p.q[2]*x;assert(A>=1&&B>=1&&A+B<=d[i]);cout<<A<<' '<<B<<' ';}cout<<'\n'<<flush;
    }
}
int main(int argc,char**argv){int den=argc>1?atoi(argv[1]):2;if(den!=2&&den!=4)return 2;if(!init(den))return 1;cout<<"PASS\n"<<flush;if(argc>2)construct_stream();}
