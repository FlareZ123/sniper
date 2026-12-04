#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;

// Exact horizon: r is the number of FIRST-player turns still available.
// A false result means the second player can prevent X from winning by that deadline.
// All shortcuts are derived from immediate completions and have their full ply cost.
template<int W> struct Bits {
    array<uint64_t,W> a{};
    bool get(int c) const {return (a[c>>6]>>(c&63))&1;}
    void add(int c) {a[c>>6]|=1ull<<(c&63);}
    void rem(int c) {a[c>>6]&=~(1ull<<(c&63));}
    bool operator==(const Bits&) const = default;
};
struct Pair {uint16_t a,b;};
struct PairOptions {Pair p[2];uint8_t sz=0;};
static uint64_t mix(uint64_t a) {a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}

template<int W> class Game {
    static constexpr int MAX=64*W;
    int n,N;
    vector<PairOptions> po;
    array<int,MAX> order{};
    array<int,MAX> weight{};
    // follow[c] is -1 for no new completion, -2 for >=2 distinct completions,
    // or the unique completion cell otherwise. Computed only when immediate is empty.
    struct Tactics {
        array<int16_t,MAX> follow;
        int win=-1; bool multi=false;
        Tactics(){follow.fill(-1);}
        void addWin(int c){if(win>=0&&win!=c)multi=true;else win=c;}
        void addFollow(int c,int d){if(follow[c]==-1)follow[c]=d;else if(follow[c]!=d)follow[c]=-2;}
    };
    struct Entry {Bits<W> x,o;uint8_t r=0,ans=0;};
    vector<Entry> tt;
    uint64_t mask;
    bool useTT=true, verbose=false; int quietLimit=0;
    uint64_t nodes=0, hits=0, quiet=0;
    Bits<W> X,O;
    array<int,16> xl{},ol{};
    int nx=0,no=0;
    bool empty(int c) const {return !X.get(c)&&!O.get(c);}
    void pushx(int c){assert(empty(c));X.add(c);xl[nx++]=c;}
    void popx(int c){assert(nx&&xl[nx-1]==c);--nx;X.rem(c);}
    void pusho(int c){assert(empty(c));O.add(c);ol[no++]=c;}
    void popo(int c){assert(no&&ol[no-1]==c);--no;O.rem(c);}
    Tactics tactics(bool x) const {
        Tactics t;
        auto &b=x?X:O; auto &z=x?O:X; auto &ls=x?xl:ol; int k=x?nx:no;
        for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){
            const auto &p=po[ls[i]*N+ls[j]];
            for(int s=0;s<p.sz;++s){int a=p.p[s].a,d=p.p[s].b;
                if(z.get(a)||z.get(d))continue;
                bool u=b.get(a),v=b.get(d);
                if(u&&v){ // A terminal state is never passed to tactics.
                    continue;
                }else if(u)t.addWin(d);
                else if(v)t.addWin(a);
                else {t.addFollow(a,d);t.addFollow(d,a);}
            }
        }
        return t;
    }
    uint64_t hash(int r)const {
        uint64_t h=0x9e3779b97f4a7c15ull*uint64_t(r);
        for(int i=0;i<W;++i){h=mix(h^mix(X.a[i]+0x100000001b3ull));h=mix(h^mix(O.a[i]+0x6a09e667f3bcc909ull));}return h;
    }
    bool finish(int r,bool ans,int *chosen,int move){
        if(useTT){auto &e=tt[hash(r)&mask];e.x=X;e.o=O;e.r=r;e.ans=ans;}
        if(chosen)*chosen=move;
        return ans;
    }
    // X is to play. No terminal square exists, and |X|=|O|.
    bool win(int r,int *chosen=nullptr){
        ++nodes;
        if(r<=0)return false;
        if(useTT&&!chosen){auto&e=tt[hash(r)&mask];if(e.r==r&&e.x==X&&e.o==O){++hits;return e.ans;}}
        auto a=tactics(true);
        if(a.win>=0)return finish(r,true,chosen,a.win);
        if(r==1)return finish(r,false,chosen,-1);
        auto b=tactics(false);
        if(b.multi)return finish(r,false,chosen,-1);
        // If O has one winning cell, X must occupy it. Otherwise O has no
        // immediate win, and adding an X stone cannot create one.
        int forced=b.win;
        auto can=[&](int c)->bool{
            if(!empty(c))return false;
            int f=a.follow[c];
            if(f==-2)return true; // X fork, O cannot win immediately, X wins next turn.
            if(r==2)return false; // a single threat can be blocked; no threat cannot win next turn.
            if(f>=0){pushx(c);pusho(f);bool ok=win(r-1);popo(f);popx(c);return ok;}
            if(quietLimit&&nx>=quietLimit)return false;
            ++quiet;
            pushx(c);
            // No X threat. Every legal O move is required. Try O's forcing
            // moves first, then cells which destroy a potential X tactic.
            auto xx=tactics(true);
            // X had no immediate completion before c, f=-1 ensures none after.
            assert(xx.win==-1);
            // b.follow is exact before c; after c some O pair completions
            // could be blocked. Use it only to order replies, never prune.
            bool ok=false, seen=false;
            for(int pass=0;pass<3&&(!seen||ok);++pass)for(int j=0;j<N&&(!seen||ok);++j){int d=order[j];if(!empty(d))continue;
                int p=(b.follow[d]!=-1)?0:(xx.follow[d]!=-1?1:2);
                if(p!=pass)continue;
                seen=true;pusho(d);ok=win(r-1);popo(d);
            }
            popx(c);return ok;
        };
        if(forced>=0){bool ans=can(forced);return finish(r,ans,chosen,ans?forced:-1);}
        // Favour forks, then single threats, then quiet moves.
        for(int pass=0;pass<3;++pass){if(pass==2&&(r==2||(quietLimit&&nx>=quietLimit)))break;
            for(int j=0;j<N;++j){int c=order[j];if(!empty(c))continue;int f=a.follow[c];int p=f==-2?0:(f>=0?1:2);if(p!=pass)continue;
                if(can(c))return finish(r,true,chosen,c);
            }
        }
        return finish(r,false,chosen,-1);
    }
    int transform(int c,int s) const {int r=c/n,t=c%n; if(s&1)swap(r,t);if(s&2)r=n-1-r;if(s&4)t=n-1-t;return r*n+t;}
    bool canonical(int c, int fixed=-1)const {for(int s=0;s<8;++s)if(fixed<0||transform(fixed,s)==fixed)if(transform(c,s)<c)return false;return true;}
public:
    Game(int n_,int bits,int quietLimit_,bool v):n(n_),N(n*n),po(N*N),tt(bits?1ull<<bits:1),mask(tt.size()-1),useTT(bits>0),verbose(v),quietLimit(quietLimit_){
        assert(N<=MAX);
        for(int r=0;r<n;++r)for(int c=0;c<n;++c)for(int d=1;r+d<n&&c+d<n;++d){int a[4]={r*n+c,r*n+c+d,(r+d)*n+c,(r+d)*n+c+d};
            for(int u=0;u<4;++u){++weight[a[u]];for(int v=u+1;v<4;++v){int z[2],k=0;for(int i=0;i<4;++i)if(i!=u&&i!=v)z[k++]=a[i];
                    for(int t=0;t<2;++t){auto &p=po[a[t?u:v]*N+a[t?v:u]];assert(p.sz<2);p.p[p.sz++]={(uint16_t)z[0],(uint16_t)z[1]};}
                }}
        }
        iota(order.begin(),order.begin()+N,0);
        stable_sort(order.begin(),order.begin()+N,[&](int a,int b){return weight[a]>weight[b];});
    }
    bool solve(int turns,int first=-1){
        auto start=chrono::steady_clock::now();
        bool global=false;
        for(int j=0;j<N;++j){int a=order[j];if(first>=0&&a!=first)continue;if(first<0&&!canonical(a))continue;
            pushx(a);bool ok=true;int cnt=0;int bad=-1;
            for(int k=0;k<N;++k){int b=order[k];if(!empty(b)||!canonical(b,a))continue;
                pusho(b);int move=-1;bool w=win(turns-1,verbose?&move:nullptr);popo(b);++cnt;
                if(verbose)cout<<"  O="<<b/n<<","<<b%n<<" -> "<<(w?"YES":"NO")<<" X="<<(move<0?-1:move/n)<<","<<(move<0?-1:move%n)<<" nodes="<<nodes<<endl;
                if(!w){ok=false;bad=b;break;}
            }
            popx(a);
            cout<<"opening "<<a/n<<","<<a%n<<" "<<(ok?"WIN":"NOT WIN")<<" replies="<<cnt<<" defense="<<(bad<0?-1:bad/n)<<","<<(bad<0?-1:bad%n)<<" nodes="<<nodes<<" hits="<<hits<<" quiet="<<quiet<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
            if(ok){global=true;break;}
        }
        cout<<"n="<<n<<" turns="<<turns<<" ply="<<2*turns-1<<" result="<<(global?"YES":"NO")<<" nodes="<<nodes<<" hits="<<hits<<" quiet="<<quiet<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
        return global;
    }
};
int main(int argc,char **argv){
    if(argc<3){cerr<<"usage: solve n turns [ttbits=20] [first=-1] [quietLimit=0] [verbose=0]\n";return 2;}
    int n=atoi(argv[1]),turns=atoi(argv[2]),bits=argc>3?atoi(argv[3]):20,first=argc>4?atoi(argv[4]):-1;int f=argc>5?atoi(argv[5]):0;bool v=argc>6?atoi(argv[6]):0;
    if(n<5||n>32||turns<2||turns>15||bits<0||bits>25)return 2;
    if(n<=8)Game<1>(n,bits,f,v).solve(turns,first);
    else if(n<=11)Game<2>(n,bits,f,v).solve(turns,first);
    else if(n<=16)Game<4>(n,bits,f,v).solve(turns,first);
    else if(n<=22)Game<8>(n,bits,f,v).solve(turns,first);
    else Game<16>(n,bits,f,v).solve(turns,first);
}
