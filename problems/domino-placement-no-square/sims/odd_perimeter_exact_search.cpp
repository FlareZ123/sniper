// Exact bounded search for the odd-by-odd perimeter problem.
// Implements the literal previous-turn rule, including global forcing.
// Safe pruning: occupied boundary cells must be a cyclic interval, and every
// remaining boundary cell must be connected to a fresh neighbour of the
// current highlight in the unoccupied board graph.
#include <bits/stdc++.h>
using namespace std;
using U = unsigned __int128;

struct Mask256 {
    uint64_t w[4] = {0,0,0,0};
    bool operator==(Mask256 const& b) const {
        return w[0]==b.w[0] && w[1]==b.w[1] && w[2]==b.w[2] && w[3]==b.w[3];
    }
};
static inline void set256(Mask256& m,int i){m.w[i>>6] |= 1ULL<<(i&63);}
static inline bool any256(Mask256 const& m){return m.w[0]||m.w[1]||m.w[2]||m.w[3];}
static inline bool intersects(Mask256 const& a,Mask256 const& b){
    return (a.w[0]&b.w[0])||(a.w[1]&b.w[1])||(a.w[2]&b.w[2])||(a.w[3]&b.w[3]);
}
static inline int first256(Mask256 const& m){
    for(int i=0;i<4;i++) if(m.w[i]) return 64*i+__builtin_ctzll(m.w[i]);
    return -1;
}
static inline void clear256(Mask256& m,int i){m.w[i>>6]&=~(1ULL<<(i&63));}
static inline bool has(U m,int i){return ((m>>i)&1)!=0;}
static inline int pop(U m){
    return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));
}
static inline U bit128(int i){return U(1)<<i;}

struct Key {
    U S;
    Mask256 P;
    int h;
    unsigned char o;
    bool operator==(Key const& b) const {return S==b.S && P==b.P && h==b.h && o==b.o;}
};
struct KeyHash {
    size_t operator()(Key const& k) const noexcept {
        uint64_t x=(uint64_t)k.S ^ ((uint64_t)(k.S>>64)*0x9e3779b97f4a7c15ULL)
                   ^ ((uint64_t)k.h<<8) ^ k.o;
        for(int i=0;i<4;i++) x ^= k.P.w[i]+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2);
        x^=x>>30; x*=0xbf58476d1ce4e5b9ULL; x^=x>>27;
        x*=0x94d049bb133111ebULL; x^=x>>31;
        return (size_t)x;
    }
};
struct Candidate {int x,y; unsigned char o; vector<int> anchors;};

int H,W,EW,Ncells,Nanchors;
vector<pair<int,int>> cellCoord,anchorCoord;
vector<Mask256> compatible;
vector<vector<Candidate>> byHighlight;
vector<int> perimeter;
U boundaryMask=0,cornerMask=0;
unordered_set<Key,KeyHash> seen;
uint64_t nodes=0,nodeLimit=100000000,bestBoundary=0,bestCorners=0;
bool found=false;
vector<pair<int,int>> path,bestPath;

int cellId(int r,int c){return (r+1)*EW+(c+1);}
int anchorId(int r,int c){return (r+1)*(W+1)+(c+1);}
int boardId(int r,int c){return r*W+c;}
bool insideRC(int r,int c){return r>=0&&r<H&&c>=0&&c<W;}
bool inside(int id){auto [r,c]=cellCoord[id];return insideRC(r,c);}
vector<int> neighbours(int id){
    auto [r,c]=cellCoord[id]; vector<int> out;
    for(auto [dr,dc]:vector<pair<int,int>>{{1,0},{-1,0},{0,1},{0,-1}}){
        int rr=r+dr,cc=c+dc;
        if(rr>=-1&&rr<=H&&cc>=-1&&cc<=W)out.push_back(cellId(rr,cc));
    }
    return out;
}
bool occupiedOrNew(U S,int r,int c,int x,int y){
    if(r==cellCoord[x].first&&c==cellCoord[x].second)return true;
    if(r==cellCoord[y].first&&c==cellCoord[y].second)return true;
    if(!insideRC(r,c))return false;
    return has(S,boardId(r,c));
}
Mask256 newBlocks(U S,Candidate const& ca){
    Mask256 C;
    // Every anchor tested is incident to a fresh candidate cell, so any
    // completed block is new.
    for(int a:ca.anchors){
        auto [r,c]=anchorCoord[a];
        if(occupiedOrNew(S,r,c,ca.x,ca.y)&&
           occupiedOrNew(S,r+1,c,ca.x,ca.y)&&
           occupiedOrNew(S,r,c+1,ca.x,ca.y)&&
           occupiedOrNew(S,r+1,c+1,ca.x,ca.y))set256(C,a);
    }
    return C;
}
bool aligned(Mask256 const& P,Mask256 const& C){
    Mask256 todo=C;
    while(any256(todo)){
        int a=first256(todo);
        if(!intersects(P,compatible[a]))return false;
        clear256(todo,a);
    }
    return true;
}
bool boundaryInterval(U S){
    int count=0,transitions=0,n=(int)perimeter.size();
    for(int i=0;i<n;i++){
        bool a=has(S,perimeter[i]),b=has(S,perimeter[(i+1)%n]);
        count+=a; transitions+=(a!=b);
    }
    return count==0||count==n||transitions==2;
}
bool boundaryReachable(U S,int h){
    U remaining=boundaryMask&~S;
    if(!remaining)return true;
    vector<char> vis(Ncells,0); vector<int> q;
    for(int x:neighbours(h))if(inside(x)){
        auto [r,c]=cellCoord[x];
        if(!has(S,boardId(r,c))&&!vis[x]){vis[x]=1;q.push_back(x);}
    }
    for(size_t i=0;i<q.size();i++)for(int v:neighbours(q[i]))if(inside(v)){
        auto [r,c]=cellCoord[v];
        if(!has(S,boardId(r,c))&&!vis[v]){vis[v]=1;q.push_back(v);}
    }
    while(remaining){
        int b=(uint64_t)remaining?__builtin_ctzll((uint64_t)remaining)
             :64+__builtin_ctzll((uint64_t)(remaining>>64));
        int r=b/W,c=b%W;
        if(!vis[cellId(r,c)])return false;
        remaining&=remaining-1;
    }
    return true;
}
void dfs(U S,int h,int o,Mask256 const& P){
    if(found||nodes>=nodeLimit)return;
    ++nodes;
    uint64_t bc=pop(S&boundaryMask),cc=pop(S&cornerMask);
    if(bc>bestBoundary){bestBoundary=bc;bestPath=path;}
    if(cc>bestCorners)bestCorners=cc;
    if((S&boundaryMask)==boundaryMask){found=true;return;}
    if(!boundaryInterval(S)||!boundaryReachable(S,h))return;
    Key key{S,P,h,(unsigned char)o};
    if(!seen.insert(key).second)return;

    vector<pair<Candidate const*,Mask256>> basics;
    bool anyCompleting=false;
    for(auto const& ca:byHighlight[h]){
        if(inside(ca.x)){
            auto [r,c]=cellCoord[ca.x];
            if(has(S,boardId(r,c)))continue;
        }
        if(inside(ca.y)){
            auto [r,c]=cellCoord[ca.y];
            if(has(S,boardId(r,c)))continue;
        }
        Mask256 C=newBlocks(S,ca);
        if(any256(C)){
            if(any256(P)&&!aligned(P,C))continue;
            anyCompleting=true; basics.push_back({&ca,C});
        }else if(ca.o!=o) basics.push_back({&ca,C});
    }
    // Global forcing: if any aligned completing basic move exists, quiet
    // basic moves are not legal.
    if(anyCompleting){
        basics.erase(remove_if(basics.begin(),basics.end(),[](auto const& z){
            return !any256(z.second);
        }),basics.end());
    }
    for(auto const& z:basics){
        auto const& ca=*z.first;
        // Outside-Q moves were included above because they can force the
        // global move choice, but cannot belong to a play with bounding box Q.
        if(!inside(ca.x)||!inside(ca.y))continue;
        auto [xr,xc]=cellCoord[ca.x]; auto [yr,yc]=cellCoord[ca.y];
        path.push_back({ca.x,ca.y});
        dfs(S|bit128(boardId(xr,xc))|bit128(boardId(yr,yc)),ca.y,ca.o,z.second);
        path.pop_back();
        if(found||nodes>=nodeLimit)return;
    }
}
string coord(int id){auto [r,c]=cellCoord[id];return "("+to_string(r)+","+to_string(c)+")";}
void printPath(vector<pair<int,int>> const& p){
    for(auto [x,y]:p)cout<<coord(x)<<" -> "<<coord(y)<<"\n";
}
void init(int h,int w){
    H=h;W=w;EW=W+2;Ncells=(H+2)*(W+2);Nanchors=(H+1)*(W+1);
    if(H*W>127||Nanchors>256||Ncells>256)throw runtime_error("capacity exceeded");
    cellCoord.assign(Ncells,{});anchorCoord.assign(Nanchors,{});
    compatible.assign(Nanchors,{});byHighlight.assign(Ncells,{});
    perimeter.clear();boundaryMask=cornerMask=0;
    for(int r=-1;r<=H;r++)for(int c=-1;c<=W;c++)cellCoord[cellId(r,c)]={r,c};
    for(int r=-1;r<H;r++)for(int c=-1;c<W;c++)anchorCoord[anchorId(r,c)]={r,c};
    for(int a=0;a<Nanchors;a++){
        auto [r,c]=anchorCoord[a];
        for(int b=0;b<Nanchors;b++){
            auto [s,t]=anchorCoord[b];
            if(r!=s&&c!=t)set256(compatible[a],b);
        }
    }
    for(int r=0;r<H;r++)for(int c=0;c<W;c++){
        int id=boardId(r,c);
        if(r==0||r==H-1||c==0||c==W-1)boundaryMask|=bit128(id);
        if((r==0||r==H-1)&&(c==0||c==W-1))cornerMask|=bit128(id);
    }
    for(int c=0;c<W;c++)perimeter.push_back(boardId(0,c));
    for(int r=1;r<H;r++)perimeter.push_back(boardId(r,W-1));
    for(int c=W-2;c>=0;c--)perimeter.push_back(boardId(H-1,c));
    for(int r=H-2;r>=1;r--)perimeter.push_back(boardId(r,0));
    for(int h0=0;h0<Ncells;h0++)if(inside(h0)){
        for(int x:neighbours(h0))for(int y:neighbours(x))if(x!=y){
            Candidate ca;ca.x=x;ca.y=y;
            auto [xr,xc]=cellCoord[x];auto [yr,yc]=cellCoord[y];
            ca.o=(xr==yr)?0:1;
            set<int> anchors;
            for(int z:{x,y}){
                auto [r,c]=cellCoord[z];
                for(auto [dr,dc]:vector<pair<int,int>>{{-1,-1},{-1,0},{0,-1},{0,0}}){
                    int ar=r+dr,ac=c+dc;
                    if(ar>=-1&&ar<H&&ac>=-1&&ac<W)anchors.insert(anchorId(ar,ac));
                }
            }
            ca.anchors.assign(anchors.begin(),anchors.end());
            byHighlight[h0].push_back(move(ca));
        }
    }
}
int main(int argc,char**argv){
    if(argc<3){cerr<<"usage: odd_perimeter_exact_search H W [node_limit]\n";return 2;}
    int h=atoi(argv[1]),w=atoi(argv[2]);
    if(argc>=4)nodeLimit=strtoull(argv[3],nullptr,10);
    if(h<3||w<3||h%2==0||w%2==0){cerr<<"H,W must be odd and >=3\n";return 2;}
    auto start=chrono::steady_clock::now();
    try{init(h,w);}catch(exception const&e){cerr<<e.what()<<"\n";return 2;}
    for(int r=0;r<H&&!found&&nodes<nodeLimit;r++)
    for(int c=0;c<W&&!found&&nodes<nodeLimit;c++)if((r+c)%2==1)
    for(auto [dr,dc]:vector<pair<int,int>>{{1,0},{-1,0},{0,1},{0,-1}}){
        int rr=r+dr,cc=c+dc;if(!insideRC(rr,cc))continue;
        int x=cellId(r,c),y=cellId(rr,cc);U S=bit128(boardId(r,c))|bit128(boardId(rr,cc));
        Mask256 P;path={{x,y}};
        dfs(S,y,(r==rr)?0:1,P);
        if(found||nodes>=nodeLimit)break;
    }
    auto ms=chrono::duration_cast<chrono::milliseconds>(chrono::steady_clock::now()-start).count();
    cout<<"BOARD "<<H<<"x"<<W<<" states="<<seen.size()<<" nodes="<<nodes
        <<" bestPrefixBoundary="<<bestBoundary<<"/"<<perimeter.size()
        <<" bestPrefixCorners="<<bestCorners<<"/4 found="<<found
        <<" capped="<<(nodes>=nodeLimit)<<" ms="<<ms<<"\n";
    if(found){cout<<"solution path:\n";printPath(path);}
    else{cout<<"best boundary-prefix path (not a solution):\n";printPath(bestPath);}
    return 0;
}
