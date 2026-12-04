// Exact finite-information optimal-horizon rule for B6 and larger.
// Independent Agent66, C++20 with 128-bit unsigned integer extension.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=__uint128_t;
using W=uint64_t;
static constexpr int MAX=100;
int pc(U x){return popcount(W(x))+popcount(W(x>>64));}
int idx(U x){assert(x);return W(x)?countr_zero(W(x)):64+countr_zero(W(x>>64));}
bool single(U x){return x&&!(x&(x-1));}
U bit(int x){return U(1)<<x;}
struct Sig{
    vector<U> forbid,edge;U singletons=0;
    void norm(){for(auto*p:{&forbid,&edge}){sort(p->begin(),p->end());p->erase(unique(p->begin(),p->end()),p->end());}}
    auto operator<=>(const Sig&)const=default;
};
struct Mixed{U inside;vector<int> out;};
struct Pair {uint8_t a,b;};
struct Opt {Pair z[2];uint8_t k=0;};
struct Tac {
    U win=0;array<int8_t,MAX> follow;bool done=false;
    Tac(){follow.fill(-1);}
    void add1(int a,int b){auto&q=follow[a];if(q==-1)q=b;else if(q!=b)q=-2;}
    void edge(int a,int b){add1(a,b);add1(b,a);}
};
struct Entry{U x=0,o=0;int sid=-1,r=0;bool w=false;};
struct State{Sig s;int outside;vector<int> next;};
struct Game{
    int R,A,N;U all;vector<U> sq;vector<Mixed> mixed;vector<int> out;vector<State> states;
    vector<int> ones,twos;vector<Opt> opts;vector<int> order,weight;vector<Entry> tt;
    uint64_t nodes=0,hits=0,quiet=0;
    static W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
    W hash(U x,U o,int sid,int r){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(sid*8+r);}
    Game(int R_,int bits=20):R(R_),A(2*R-1),N(R*R),all((U(1)<<N)-1),opts(N*N),weight(N),tt(size_t(1)<<bits){assert(R>=3&&R<=10);
        for(int i=0;i<A;++i)for(int j=0;j<A;++j)if(i>=R||j>=R)out.push_back(i*A+j);
        for(int i=0;i<A;++i)for(int j=0;j<A;++j)for(int d=1;i+d<A&&j+d<A;++d){Mixed m{};for(auto [a,b]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(a<R&&b<R)m.inside|=bit(a*R+b);else m.out.push_back(a*A+b);}if(m.out.empty())sq.push_back(m.inside);else if(m.inside){assert(m.out.size()>=2);mixed.push_back(m);}}
        for(U s:sq){array<int,4> v;U t=s;for(int i=0;i<4;++i){v[i]=idx(t);t&=t-1;weight[v[i]]++;}for(int a=0;a<4;++a)for(int b=a+1;b<4;++b){int z[2],k=0;for(int c=0;c<4;++c)if(c!=a&&c!=b)z[k++]=v[c];for(auto [u,w]:{pair{v[a],v[b]},pair{v[b],v[a]}}){auto&p=opts[u*N+w];assert(p.k<2);p.z[p.k++]={uint8_t(z[0]),uint8_t(z[1])};}}}
        order.resize(N);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return weight[a]>weight[b];});
        states.push_back({{},0,{}});map<Sig,int> m2;
        auto get2=[&](Sig s){auto it=m2.find(s);if(it!=m2.end())return it->second;int id=states.size();m2.emplace(s,id);states.push_back({move(s),2,{}});twos.push_back(id);return id;};
        vector<int> cls;for(int p:out){int id=states.size();states.push_back({signature(p,-1),1,{}});ones.push_back(id);cls.push_back(id);}
        vector<int> far;for(int p=0;p<=4*R-1;++p){int id=states.size();states.push_back({{},1,{}});ones.push_back(id);far.push_back(id);}
        auto profile=[&](int p,int c){int x=c/R,y=c%R;if(p==0)return false;if(p<=R)return x==p-1;if(p<=2*R)return y==p-R-1;return x-y==p-(2*R+1)-(R-1);};
        auto nearHazard=[&](int p,int c){int a=p/A,b=p%A,x=c/R,y=c%R;if(a==x){int d=abs(b-y);return d>0&&a+d>=A;}if(b==y){int d=abs(a-x);return d>0&&b+d>=A;}return false;};
        for(size_t i=0;i<out.size();++i)for(size_t j=i+1;j<out.size();++j){int k=get2(signature(out[i],out[j]));states[cls[i]].next.push_back(k);states[cls[j]].next.push_back(k);}
        for(size_t i=0;i<out.size();++i){int u=cls[i],p=out[i];Sig s=states[u].s;int k=get2(s);states[u].next.push_back(k);for(int j:far)states[j].next.push_back(k);
            for(int c=0;c<N;++c)if(nearHazard(p,c)){Sig z=s;z.singletons|=bit(c);k=get2(z);states[u].next.push_back(k);for(int t=0;t<(int)far.size();++t)if(profile(t,c))states[far[t]].next.push_back(k);}}
        int e=get2({});for(int t=0;t<(int)far.size();++t){states[far[t]].next.push_back(e);for(int c=0;c<N;++c)if(profile(t,c)){Sig z;z.singletons=bit(c);int k=get2(z);states[far[t]].next.push_back(k);}}
        states[0].next=ones;size_t transitions=0;for(int i:ones){auto&v=states[i].next;sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());transitions+=v.size();}
        cout<<"R "<<R<<" A "<<A<<" inner "<<sq.size()<<" mixed "<<mixed.size()<<" one "<<ones.size()<<" two "<<twos.size()<<" transitions "<<transitions<<endl;
    }
    Sig signature(int p,int q){Sig s;for(auto&m:mixed){int k=count(m.out.begin(),m.out.end(),p)+count(m.out.begin(),m.out.end(),q);int in=pc(m.inside);if(in==2){if(k==1)s.forbid.push_back(m.inside);else if(k==2)s.edge.push_back(m.inside);}else if(in==1&&k==2)s.singletons|=m.inside;}s.norm();return s;}
    Tac tactics(U x,U o){Tac t;U z=x;while(z){int i=idx(z);z&=z-1;U w=z;while(w){int j=idx(w);w&=w-1;auto p=opts[i*N+j];for(int k=0;k<p.k;++k){auto[a,b]=p.z[k];U A=bit(a),B=bit(b);if(o&(A|B))continue;bool u=x&A,v=x&B;if(u&&v)t.done=true;else if(u)t.win|=B;else if(v)t.win|=A;else t.edge(a,b);}}}return t;}
    bool win(U x,U o,int r,int sid){++nodes;assert(!(x&o));const auto&st=states[sid];const auto&s=st.s;auto tx=tactics(x,o),to=tactics(o,x);if(to.done)return false;for(U e:s.edge)if((e&o)==e)return false;if(tx.done)return true;if(r<=0)return false;if(tx.win)return true;if(r==1)return false;
        if(s.singletons&o)return false;for(U e:s.forbid)if((e&o)==e)return false;
        U co=to.win;for(U e:s.edge)if(single(e&o)&&!(e&x))co|=e&~o;if(co&&!single(co))return false;
        auto &ce=tt[hash(x,o,sid,r)&(tt.size()-1)];if(ce.sid==sid&&ce.r==r&&ce.x==x&&ce.o==o){++hits;return ce.w;}
        auto finish=[&](bool v){ce={x,o,sid,r,v};return v;};
        U legal=all&~(x|o);if(co)legal&=co;
        for(int c:order)if(legal&bit(c)){int f=tx.follow[c];if(f==-2)return finish(true);}
        if(r==2)return finish(false);
        for(int c:order)if(legal&bit(c)){int f=tx.follow[c];if(f>=0&&win(x|bit(c),o|bit(f),r-1,sid))return finish(true);}
        // At most one extra quiet move, only X3; no third outside O mark.
        if(pc(x)!=2||st.outside>=2)return finish(false);
        for(int c:order)if((legal&bit(c))&&tx.follow[c]==-1){++quiet;U xx=x|bit(c);bool ok=true;auto nx=tactics(xx,o);assert(!nx.win&&!nx.done);
            for(int pass=0;pass<3&&ok;++pass)for(int d:order)if(!((xx|o)&bit(d))){int p=to.follow[d]>=0?0:(nx.follow[d]>=0?1:2);if(p==pass&&!win(xx,o|bit(d),r-1,sid)){ok=false;break;}}
            if(ok)for(int t:st.next)if(!win(xx,o,r-1,t)){ok=false;break;}
            if(ok)return finish(true);
        }
        return finish(false);
    }
    bool inner(int a,int b,int z,int turns){if(z==a||z==b)return false;U x=bit(a)|bit(b),o=bit(z);for(int d:order)if(!((x|o)&bit(d))&&!win(x,o|bit(d),turns-2,0))return false;for(int sid:ones)if(!win(x,o,turns-2,sid))return false;return true;}
    bool outerType(int a,int b,int turns,int sid){U x=bit(a)|bit(b);for(int d:order)if(!(x&bit(d))&&!win(x,bit(d),turns-2,sid))return false;for(int t:states[sid].next)if(!win(x,0,turns-2,t))return false;return true;}
    bool menu(int a,int turns,bool finite){
        if(finite)states[0].next.clear();vector<int> choices;
        for(int c:order)if(c!=a){int dx=abs(c/R-a/R),dy=abs(c%R-a%R);if(max(dx,dy)<=2&&(dx==0||dy==0||dx==dy))choices.push_back(c);}
        int count=0;set<int> used;
        for(int z=0;z<N;++z)if(z!=a){bool ok=false;for(int c:choices){if(c==z)continue;if(!finite){if(!inner(a,c,z,turns))continue;}else{U x=bit(a)|bit(c),o=bit(z);bool w=true;for(int d:order)if(!((x|o)&bit(d))&&!win(x,o|bit(d),turns-2,0)){w=false;break;}if(!w)continue;}ok=true;used.insert(c);break;}if(!ok){cout<<"MENU FAIL IN "<<z/R<<","<<z%R<<endl;return false;}++count;}
        if(!finite)for(int sid:ones){bool ok=false;for(int c:choices)if(outerType(a,c,turns,sid)){ok=true;used.insert(c);break;}if(!ok){cout<<"MENU FAIL OUT "<<sid<<endl;return false;}++count;}
        cout<<"MENU PASS R "<<R<<" opening "<<a/R<<","<<a%R<<" turns "<<turns<<" finite "<<finite<<" choices "<<choices.size()<<" reply types "<<count<<" used "<<used.size()<<" nodes "<<nodes<<endl;return true;
    }
};
int main(int argc,char**argv){
    if(argc==1){for(int R=6;R<=9;++R){Game g(R,20);int a=(R-1)/2*(R+1);assert(g.menu(a,R<9?8:7,R<9));}cout<<"ALL MENUS PASS"<<endl;return 0;}
    if(argc!=2)return 2;int R=atoi(argv[1]);assert(R>=6&&R<=9);Game g(R,20);int a=(R-1)/2*(R+1);return !g.menu(a,R<9?8:7,R<9);
}
