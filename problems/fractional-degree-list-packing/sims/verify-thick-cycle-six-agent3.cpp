// Exact enumeration for 6-label two-edge path compatibility.
// Build: c++ -O3 -std=c++17 verify-thick-cycle-six-agent3.cpp -o check6
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=6, ALL=63;
using Board=array<int,N>;
vector<Board> perms, boards, reps;
vector<int> masks;
int pc(int x){return __builtin_popcount((unsigned)x);}
uint64_t code(Board a){uint64_t z=0;for(int x:a)z=(z<<6)|x;return z;}
void generate(int rem,int pos,int first,Board a,Board &deg){
    if(!rem){for(int i=pos;i<N;i++)a[i]=0;sort(a.begin(),a.end());boards.push_back(a);return;}
    if(pos==N)return;
    for(int j=first;j<(int)masks.size();j++){
        int x=masks[j],k=pc(x);if(k>rem)continue;bool ok=true;
        for(int i=0;i<N;i++)if((x>>i&1)&&deg[i]>=3){ok=false;break;}
        if(!ok)continue;
        a[pos]=x;for(int i=0;i<N;i++)deg[i]+=x>>i&1;
        generate(rem-k,pos+1,j,a,deg);
        for(int i=0;i<N;i++)deg[i]-=x>>i&1;
    }
}
Board rows(Board a){Board r{};for(int j=0;j<N;j++)for(int i=0;i<N;i++)if(a[j]>>i&1)r[i]|=1<<j;return r;}
int support(Board a){int r=0;for(int x:a)r|=x;return r;}
int countcols(Board a){int s=0;for(int x:a)s+=x!=0;return s;}
struct Arrangement {Board c,r;int colmask;};
vector<Arrangement> arrangements(Board b){
    vector<Arrangement> out;
    for(auto p:perms){Arrangement a{};for(int i=0;i<N;i++){a.c[p[i]]=b[i];if(b[i])a.colmask|=1<<p[i];}a.r=rows(a.c);out.push_back(a);}
    return out;
}
// With <=12 forbidden cells, the minimal Hall rectangles are
// 1x6,2x5,3x4,4x3,5x2,6x1.
bool good(Arrangement const &b,Board const &c,Board const &cr,vector<int> const &danger,int rs,int cm){
    int seen=0;
    for(int i:danger){int u=b.r[i]|cr[i];if(u==ALL)return false;if(pc(u)==5){int t=ALL^u;if(seen&t)return false;seen|=t;}}
    seen=0;
    for(int j=0;j<N;j++){int u=b.c[j]|c[j];if(u==ALL)return false;if(pc(u)==5){int t=ALL^u;if(seen&t)return false;seen|=t;}}
    if((rs==3||rs==4)&&pc(b.colmask|cm)==12/rs){int total=0;for(int j=0;j<N;j++)total+=pc(b.c[j]|c[j]);if(total==12)return false;}
    return true;
}
int overlap(Board p,int P,int Q){int s=0;for(int i=0;i<N;i++)s+=bool(P>>i&1)&&bool(Q>>p[i]&1);return s;}
int size_of(int type){return type==2?3:2;}
int count_of(int type){return type==0?288:type==1?432:360;}
bool condition(int type,int k){return type==0?k==0:type==1?k>=1:k>=2;}
int second_set(int a,int b,int k){return ((1<<k)-1)|(((1<<(b-k))-1)<<a);}
void check_pair_types(){
    int cases=0,failures=0;
    for(int x=0;x<3;x++)for(int y=x;y<3;y++)if(count_of(x)+count_of(y)<=720){
        int a=size_of(x),b=size_of(y),P=(1<<a)-1;
        for(int k=0;k<=min(a,b);k++)for(int l=0;l<=min(a,b);l++){
            int R=second_set(a,b,k),S=second_set(a,b,l);bool ok=false;
            for(auto p:perms)if(condition(x,overlap(p,P,P))&&condition(y,overlap(p,R,S))){ok=true;break;}
            bool expected_fail=(x==0&&y==1&&k==2&&l==2)||(x==2&&y==2&&((k==0&&l==3)||(k==3&&l==0)));
            assert(ok!=expected_fail);cases++;failures+=!ok;
        }
    }
    assert(cases==43&&failures==3);
    cout<<"Overlap profiles: "<<cases<<", exactly "<<failures<<" incompatible\n";
}
int main(){
    Board p={0,1,2,3,4,5};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
    assert(perms.size()==720);
    for(int x=1;x<64;x++)if(pc(x)<=3)masks.push_back(x);
    Board a{},degree{};generate(6,0,0,a,degree);
    sort(boards.begin(),boards.end());boards.erase(unique(boards.begin(),boards.end()),boards.end());
    assert(boards.size()==8166);
    unordered_set<uint64_t> seen;int minperm=720;
    for(auto b:boards){
        int ct=0;for(auto p:perms){bool ok=true;for(int i=0;i<N;i++)if(b[p[i]]>>i&1){ok=false;break;}ct+=ok;}
        minperm=min(minperm,ct);
        if(seen.count(code(b)))continue;
        reps.push_back(b);
        for(auto p:perms){Board c{};for(int j=0;j<N;j++)for(int i=0;i<N;i++)if(b[j]>>i&1)c[j]|=1<<p[i];sort(c.begin(),c.end());seen.insert(code(c));}
    }
    assert(boards.size()==seen.size()&&reps.size()==68&&minperm==144);
    cout<<"Boards: "<<boards.size()<<", first-board orbits: "<<reps.size()<<", minimum permitted permutations: "<<minperm<<"\n";
    long long pairs=0;array<int,3> small{};int ming=720;
    for(auto b:reps){
        auto ar=arrangements(b);auto br=rows(b);int bs=support(b),bc=countcols(b),bmax=0;
        for(int x:b)bmax=max(bmax,pc(x));
        for(auto c:boards){
            pairs++;auto cr=rows(c);int rs=pc(bs|support(c)),cm=0,cmax=0;
            for(int j=0;j<N;j++){if(c[j])cm|=1<<j;cmax=max(cmax,pc(c[j]));}
            vector<int> danger;for(int i=0;i<N;i++)if(pc(br[i])+pc(cr[i])>=5)danger.push_back(i);
            if(danger.empty()&&bmax+cmax<5&&(!(rs==3||rs==4)||max(bc,countcols(c))>12/rs))continue;
            array<bool,720> g{};int sz=0;
            for(int j=0;j<720;j++){g[j]=good(ar[j],c,cr,danger,rs,cm);sz+=g[j];}
            ming=min(ming,sz);assert(sz>=288);
            if(sz>432)continue;
            int type=-1,P=0;
            Board K32={0,0,0,0,7,7},K32opp={0,0,0,0,56,56},K23={0,0,0,3,3,3};
            if(b==K32&&c==K32opp){type=0;P=48;}
            if(b==K32&&c==K32){type=1;P=48;}
            if(b==K23&&c==K23){type=2;P=56;}
            assert(type>=0&&sz==count_of(type));small[type]++;
            for(int j=0;j<720;j++)assert(g[j]==condition(type,overlap(perms[j],P,P)));
        }
    }
    assert(pairs==555288&&ming==288&&small[0]==1&&small[1]==1&&small[2]==1);
    cout<<"Two-edge profiles: "<<pairs<<", min size "<<ming<<", exactly 3 small types\n";
    check_pair_types();
}
