#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Abstract local strategy for every board containing A x A, A=2R-1.
// First player plays only in R x R. After at most three initial quiet moves,
// all X moves create at least one immediate threat (or complete a square).
// A third quiet X move is allowed only if fewer than two outside O marks
// have occurred. Thus at most two O stones outside R ever occur
// along a line on which O always answers single X threats.
constexpr int W=16,MAX=64*W;
struct Bits {array<uint64_t,W> a{};bool get(int c)const{return (a[c>>6]>>(c&63))&1;}void add(int c){a[c>>6]|=1ull<<(c&63);}void rem(int c){a[c>>6]&=~(1ull<<(c&63));}bool operator==(const Bits&)const=default;};
struct Pair {uint16_t a,b;};struct PairOptions{Pair p[2];uint8_t sz=0;};
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}
struct Tactics{array<int16_t,MAX> follow;int win=-1;bool multi=false;Tactics(){follow.fill(-1);}void addWin(int c){if(win>=0&&win!=c)multi=true;else win=c;}void addFollow(int c,int d){if(follow[c]==-1)follow[c]=d;else if(follow[c]!=d)follow[c]=-2;}};
struct Entry{Bits x,o;uint16_t hazard,profile;uint8_t r=0,far=0,ans=0;};
class Game{
    int R,A,N;vector<PairOptions> po;vector<int> xo,oo;vector<int> weight;
    Bits X,O;array<int,16> xl{},ol{};int nx=0,no=0,far=0,outside=0,hazard=-1,profile=-1;
    uint64_t nodes=0,hits=0,quiet=0,abstractBranches=0;bool verbose=false;
    vector<Entry> tt;uint64_t mask;
    bool inside(int c)const{return c>=0&&c/A<R&&c%A<R;}
    bool empty(int c)const{return !X.get(c)&&!O.get(c);}
    void pushx(int c){assert(empty(c)&&inside(c));X.add(c);xl[nx++]=c;}
    void popx(int c){assert(nx&&xl[nx-1]==c);--nx;X.rem(c);}
    void pusho(int c){assert(empty(c));O.add(c);ol[no++]=c;if(!inside(c))++outside;}
    void popo(int c){assert(no&&ol[no-1]==c);--no;O.rem(c);if(!inside(c))--outside;}
    Tactics tactics(bool x)const{
        Tactics t;const auto&b=x?X:O;const auto&z=x?O:X;const auto&ls=x?xl:ol;int k=x?nx:no;
        for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){const auto&p=po[ls[i]*N+ls[j]];for(int s=0;s<p.sz;++s){int a=p.p[s].a,d=p.p[s].b;if(z.get(a)||z.get(d))continue;bool u=b.get(a),v=b.get(d);if(u&&v)continue;else if(u)t.addWin(d);else if(v)t.addWin(a);else{t.addFollow(a,d);t.addFollow(d,a);}}}
        return t;
    }
    uint64_t hash(int r)const{uint64_t h=mix(0x9e3779b97f4a7c15ull*uint64_t(r)+((uint64_t)(hazard+1)<<16)+((uint64_t)(profile+1)<<32)+far);for(int i=0;i<(N+63)/64;++i){h=mix(h^mix(X.a[i]+0x100000001b3ull));h=mix(h^mix(O.a[i]+0x6a09e667f3bcc909ull));}return h;}
    bool finish(int r,bool ans,int*chosen,int move){auto&e=tt[hash(r)&mask];e.x=X;e.o=O;e.r=r;e.hazard=hazard+1;e.profile=profile+1;e.far=far;e.ans=ans;if(chosen)*chosen=move;return ans;}
    // Universal over actual near reply or a far reply. When the second
    // outside mark is played and at least one is far, universally quantify
    // over a singleton hazard in the small square (or no hazard).
    bool inProfile(int c)const{
        if(profile<0)return true;
        if(profile==0)return false;
        int x=c/A,y=c%A;
        if(profile<=R)return x==profile-1;
        if(profile<=2*R)return y==profile-R-1;
        return x-y==profile-(2*R+1)-(R-1);
    }
    bool possibleHazard(int c)const{
        if(!inProfile(c))return false;
        if(far==2)return true;
        int p=-1;for(int i=0;i<no;++i)if(!inside(ol[i])){assert(p<0);p=ol[i];}
        assert(p>=0);int a=p/A,b=p%A,x=c/A,y=c%A;
        // p and c must be corners of a common axis-aligned square.
        // If they are opposite corners, every other corner is near.
        // If adjacent, only the perpendicular extension can be far.
        if(a==x){int d=abs(b-y);return d>0&&a+d>=A;}
        if(b==y){int d=abs(a-x);return d>0&&b+d>=A;}
        return false;
    }
    bool allHazards(int r){
        assert(outside==2&&far>=1&&hazard<0);
        ++abstractBranches;
        if(!win(r))return false;
        for(int c:xo){if(X.get(c)||!possibleHazard(c))continue;hazard=c;bool w=win(r);hazard=-1;if(!w)return false;}
        return true;
    }
    bool farReply(int r){
        assert(outside<2&&hazard<0);
        ++outside;++far;bool w=true;
        if(outside==2)w=allHazards(r);
        else{
            assert(profile<0);
            for(int p=0;p<=4*R-1&&w;++p){profile=p;w=win(r);}
            profile=-1;
        }
        --far;--outside;return w;
    }
    bool nearReply(int r,int c){
        assert(empty(c));pusho(c);bool w=(outside==2&&far>=1&&hazard<0)?allHazards(r):win(r);popo(c);return w;
    }
    bool win(int r,int*chosen=nullptr){
        ++nodes;
        if(r<=0)return false;
        assert(nx==no+far);
        auto&e=tt[hash(r)&mask];if(!chosen&&e.r==r&&e.hazard==hazard+1&&e.profile==profile+1&&e.far==far&&e.x==X&&e.o==O){++hits;return e.ans;}
        auto a=tactics(true);if(a.win>=0){assert(inside(a.win));return finish(r,true,chosen,a.win);}
        if(r==1)return finish(r,false,chosen,-1);
        // A hazard is a possible unique small-board corner of a square
        // containing both outside marks, at least one far. Its fourth
        // corner is outside the small board, so pessimistically regard
        // occupation of the hazard by O as an unblockable O completion.
        if(hazard>=0&&O.get(hazard))return finish(r,false,chosen,-1);
        auto b=tactics(false);if(b.multi||(b.win>=0&&!inside(b.win)))return finish(r,false,chosen,-1);
        int forced=b.win;
        auto can=[&](int c)->bool{
            if(!empty(c))return false;
            int f=a.follow[c];if(f==-2)return true;
            if(r==2)return false;
            if(f>=0){assert(inside(f));pushx(c);pusho(f);bool w=win(r-1);popo(f);popx(c);return w;}
            if(nx>=3||(nx>=2&&outside>=2))return false;
            ++quiet;pushx(c);bool ok=true;
            auto xx=tactics(true);assert(xx.win==-1);
            // Every legal near reply, and every possible abstract far reply.
            // Try strong near replies before irrelevant ones.
            for(int pass=0;pass<3&&ok;++pass)for(int d:oo){if(!empty(d))continue;int p=(b.follow[d]!=-1)?0:(xx.follow[d]!=-1?1:2);if(p!=pass)continue;ok=nearReply(r-1,d);if(!ok)break;}
            if(ok)ok=farReply(r-1);
            popx(c);return ok;
        };
        if(forced>=0){bool w=can(forced);return finish(r,w,chosen,w?forced:-1);}
        for(int pass=0;pass<3;++pass){if(pass==2&&(r==2||nx>=3||(nx>=2&&outside>=2)))break;for(int c:xo){if(!empty(c))continue;int f=a.follow[c];int p=f==-2?0:(f>=0?1:2);if(p==pass&&can(c))return finish(r,true,chosen,c);}}
        return finish(r,false,chosen,-1);
    }
public:
    Game(int R_,int bits,bool v):R(R_),A(2*R_-1),N(A*A),po(N*N),weight(N),verbose(v),tt(1ull<<bits),mask(tt.size()-1){
        assert(N<=MAX);
        for(int r=0;r<A;++r)for(int c=0;c<A;++c)for(int d=1;r+d<A&&c+d<A;++d){int a[4]={r*A+c,r*A+c+d,(r+d)*A+c,(r+d)*A+c+d};for(int u=0;u<4;++u){if(r+d<R&&c+d<R)++weight[a[u]];for(int v=u+1;v<4;++v){int z[2],k=0;for(int i=0;i<4;++i)if(i!=u&&i!=v)z[k++]=a[i];for(int t=0;t<2;++t){auto&p=po[a[t?u:v]*N+a[t?v:u]];assert(p.sz<2);p.p[p.sz++]={(uint16_t)z[0],(uint16_t)z[1]};}}}}
        oo.resize(N);iota(oo.begin(),oo.end(),0);stable_sort(oo.begin(),oo.end(),[&](int a,int b){return weight[a]>weight[b];});for(int c:oo)if(inside(c))xo.push_back(c);
    }
    bool solve(int turns,int first){auto start=chrono::steady_clock::now();assert(inside(first));pushx(first);bool ok=true;int count=0;
        for(int c:oo){if(!empty(c))continue;int move=-1;pusho(c);bool w=win(turns-1,verbose?&move:nullptr);popo(c);++count;
            if(verbose||!w)cout<<"reply "<<c/A<<","<<c%A<<" result "<<w<<" X="<<(move<0?-1:move/A)<<","<<(move<0?-1:move%A)<<" nodes="<<nodes<<endl;
            if(!w){ok=false;break;}}
        if(ok){ok=farReply(turns-1);cout<<"far replies "<<ok<<endl;}
        popx(first);cout<<"R="<<R<<" A="<<A<<" turns="<<turns<<" opening="<<first/A<<","<<first%A<<" result="<<(ok?"YES":"NO")<<" near_replies="<<count<<" nodes="<<nodes<<" hits="<<hits<<" quiet="<<quiet<<" abstract="<<abstractBranches<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return ok;
    }
};
int main(int argc,char**argv){int R=argc>1?atoi(argv[1]):9,turns=argc>2?atoi(argv[2]):7,bits=argc>3?atoi(argv[3]):20;int r=argc>4?atoi(argv[4]):R/2,c=argc>5?atoi(argv[5]):R/2;bool v=argc>6?atoi(argv[6]):0;if(R<5||R>16||turns<2||turns>8||bits<0||bits>22||r<0||r>=R||c<0||c>=R)return 2;Game g(R,bits,v);g.solve(turns,r*(2*R-1)+c);}
