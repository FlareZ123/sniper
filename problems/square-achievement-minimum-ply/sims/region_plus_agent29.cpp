// Agent29 independent square-game certificate, 2026-12-04.
// g++ -std=c++20 -O3 -Wall -Wextra region_plus_agent29.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
U bit(int i){return U(1)<<i;}
int pc(U x){return std::popcount(x);}
int idx(U x){return std::countr_zero(x);}
struct Key{U x,o; bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(Key k)const {
    return std::hash<U>{}(k.x^(k.o+0x9e3779b97f4a7c15ULL+(k.x<<6)+(k.x>>2)));
}};
using Cache=std::unordered_map<Key,bool,Hash>;
U region(){
    U p=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)p|=bit(6*i+j);
    for(int i:{0,2,4})p|=bit(6*i+5)|bit(30+i);
    return p;
}
struct Game{
    const int h;const U A;const bool outer;
    static constexpr U F=(U(1)<<36)-1;
    struct Plus{U center,arms;};
    std::vector<U> sq,pair;std::vector<Plus> pl;
    Cache memo;std::array<Cache,4> pmemo;
    Game(int H,U allowed,bool exterior=false):h(H),A(allowed),outer(exterior){
        for(int d=1;d<6;d++)for(int i=0;i+d<6;i++)for(int j=0;j+d<6;j++)
            sq.push_back(bit(6*i+j)|bit(6*(i+d)+j)|bit(6*i+j+d)|bit(6*(i+d)+j+d));
        for(int d=1;d<6;d++)for(int i=0;i+d<11;i++)for(int j=0;j+d<11;j++){
            U z=0;for(int a:{i,i+d})for(int b:{j,j+d})if(a<6&&b<6)z|=bit(6*a+b);
            if(pc(z)==2)pair.push_back(z);
        }
        std::sort(pair.begin(),pair.end());pair.erase(std::unique(pair.begin(),pair.end()),pair.end());
        for(int d=1;d<=2;d++)for(int i=d;i+d<6;i++)for(int j=d;j+d<6;j++){
            U box=0;for(int a:{i-d,i,i+d})for(int b:{j-d,j,j+d})box|=bit(6*a+b);
            if(!(box&~A))pl.push_back({bit(6*i+j),bit(6*(i-d)+j)|bit(6*(i+d)+j)|bit(6*i+j-d)|bit(6*i+j+d)});
        }
    }
    U completions(U x,U o)const {
        U t=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)t|=s&~x;return t;
    }
    bool won(U o)const{for(U s:sq)if((s&o)==s)return true;return false;}
    bool outside_safe(U o)const{if(outer)for(U p:pair)if((p&o)==p)return false;return true;}
    // Reachable calls have no outstanding X completion because O blocked.
    bool pure(U x,U o){
        int r=h-pc(x);if(r<=0||won(o))return false;
        if(completions(x,o)&A)return true;
        if(r<=1||!outside_safe(o))return false;
        Key k{x,o};if(auto i=memo.find(k);i!=memo.end())return i->second;
        U t=completions(o,x);bool yes=false;
        if(pc(t)<=1&&!(t&~A)){
            std::array<U,36> by{};
            for(U s:sq)if(!(s&o)&&pc(s&x)==2){
                U z=s&~x,v=z&-z,w=z^v;by[idx(v)]|=w;by[idx(w)]|=v;
            }
            U cand=A&~(x|o);if(t)cand&=t;
            for(;cand;cand&=cand-1){
                int j=idx(cand);U m=by[j];
                if(m&&!(m&~A)&&(pc(m)>1||pure(x|bit(j),o|m))){yes=true;break;}
            }
        }
        memo.emplace(k,yes);return yes;
    }
    bool root(int a){
        if(!(A&bit(a)))return false;
        for(U m=F&~bit(a);m;m&=m-1){
            U o=m&-m;bool yes=false;
            for(U z=A&~(bit(a)|o);z;z&=z-1){
                U x=bit(a)|(z&-z);bool ok=true;
                for(U q=F&~(x|o);q;q&=q-1)if(!pure(x,o|(q&-q))){ok=false;break;}
                if(ok){yes=true;break;}
            }
            if(!yes)return false;
        }
        return true;
    }
    // Exact line move: all X threats must lie in A, no remaining O threat.
    U force(U x,U o,U z){
        if(!(A&z)||((x|o)&z)||won(o)||!outside_safe(o)||h-pc(x)<2)return 0;
        U tx=completions(x|z,o);
        if(completions(o,x|z)||(tx&~A))return 0;
        return tx;
    }
    bool arms(U x,U o,U missing){
        for(U m=missing;m;m&=m-1){
            U z=m&-m,t=force(x,o,z);
            if(pc(t)>=2)return true;
            if(t&&arms(x|z,o|t,missing^z))return true;
        }
        return false;
    }
    bool plus(U x,U o,int d){
        if(h-pc(x)<2||won(o)||!outside_safe(o))return false;
        Key k{x,o};auto& c=pmemo[d];if(auto i=c.find(k);i!=c.end())return i->second;
        bool yes=false;
        if(!completions(o,x))for(auto p:pl)
            if((p.center&x)&&!(p.arms&o)&&arms(x,o,p.arms&~x)){yes=true;break;}
        if(!yes&&d)for(U m=A&~(x|o);m;m&=m-1){
            U z=m&-m,t=force(x,o,z);
            if(pc(t)==1&&plus(x|z,o|t,d-1)){yes=true;break;}
        }
        c.emplace(k,yes);return yes;
    }
};
int opening(int o,int mode){
    if(o<0)return mode==1?20:15;
    int a=o/6-2,b=o%6-2;
    if(mode==0){
        if(o==8||o==9)return 20;
        if(o==15)return 13;
        if(o==20||o==21)return 8;
        return 15;
    }
    if(mode==1){
        if(std::abs(a)>=std::abs(b))return a>0?8:20;
        return b>0?13:15;
    }
    if(std::max(std::abs(a),std::abs(b))>=2)return std::abs(a)>=std::abs(b)?15:20;
    if(a==1)return 8;
    if(b==1)return 13;
    if(a==-1)return 20;
    return 15;
}
void upper(int mode){
    U P=region();Game in(9,P),out(mode==2?9:8,P,true);
    assert(out.pair.size()==70&&in.pl.size()==12);
    int inside=0,single=0;std::array<int,4> it{},ot{};
    auto test=[&](Game& g,U x,U o,std::array<int,4>& count){
        if(mode!=2)return g.pure(x,o);
        for(int d=0;d<=3;d++)if(g.plus(x,o,d)){count[d]++;return true;}
        return false;
    };
    for(int a=-1;a<36;a++)if(a!=14){
        int b=opening(a,mode);assert(b!=a&&b!=14&&(P&bit(b)));
        U x=bit(14)|bit(b);
        if(a>=0){assert(test(out,x,bit(a),ot));++single;}
        for(int c=0;c<36;c++)if(c!=14&&c!=b&&c!=a){
            if(a<0){assert(test(out,x,bit(c),ot));++single;}
            else{assert(test(in,x,bit(a)|bit(c),it));++inside;}
        }
    }
    assert(inside==1155&&single==69);
    std::cout<<"upper mode="<<mode<<" inside="<<inside<<" single="<<single<<"\n";
    if(mode==2){
        assert((it==std::array<int,4>{991,88,52,24}));
        assert((ot==std::array<int,4>{65,3,1,0}));
        std::cout<<"minimum tempo counts: 991 88 52 24 / 65 3 1 0\n";
    }
    // Exact local threats of both exterior lines; geometric hazard proof is in manuscript.
    for(int tr=0;tr<2;tr++)for(int w=0;w<2;w++){
        auto c=[&](int i,int j){return tr?6*j+i:6*i+j;};
        U x=bit(c(2,2))|bit(c(3,2)),o=0;
        int moves[2][3]={{c(3,1),c(4,2),c(3,3)},{c(2,1),c(2,3),c(1,2)}};
        int blocks[2][2]={{c(2,1),c(4,1)},{c(3,1),c(3,3)}};
        U fork[2]={bit(c(2,3))|bit(c(4,3)),bit(c(1,1))|bit(c(1,3))};
        for(int j=0;j<3;j++){
            U z=bit(moves[w][j]);assert((P&z)&&!(z&(x|o)));x|=z;
            U t=in.completions(x,o);assert(!(t&~P)&&!in.completions(o,x));
            if(j<2){assert(t==bit(blocks[w][j]));o|=t;}else assert(t==fork[w]);
        }
    }
}
void lower(int h){
    U F=Game::F,P=region();int wins=0;
    for(int a:{0,1,2,7,8,14}){Game g(h,F);if(g.root(a)){assert(a==14);wins++;}}
    assert(wins==1);U m=bit(14);
    for(int i=0;i<36;i++)if(i!=14){Game g(h,F^bit(i));if(!g.root(14))m|=bit(i);}
    std::cout<<"mandatory horizon="<<h<<" size="<<pc(m)<<" mask="<<m<<"\n";
    if(h==9){assert(m==P);return;}
    assert(pc(m)==29);int ans[3]={};U winner=0,extras=F^m;
    for(U s=extras;;s=(s-1)&extras){
        if(pc(s)<=2){Game g(h,m|s);if(g.root(14)){ans[pc(s)]++;winner=m|s;}}
        if(!s)break;
    }
    assert(ans[0]==0&&ans[1]==0&&ans[2]==1&&winner==P);
    std::cout<<"unlimited unique minimum="<<pc(winner)<<" mask="<<winner<<"\n";
}
void defaults(){
    U P=region();Game in(9,P),out(9,P,true);
    std::array<int,36> a{},b{};
    for(int o=0;o<36;o++)if(o!=14){
        for(U m=P&~(bit(14)|bit(o));m;m&=m-1){
            U z=m&-m,x=bit(14)|z;bool ok=true;
            for(int q=0;q<36;q++)if(q!=14&&bit(q)!=z&&q!=o&&!in.plus(x,bit(o)|bit(q),3)){ok=false;break;}
            if(ok){a[idx(z)]++;if(out.plus(x,bit(o),3))b[idx(z)]++;}
        }
    }
    assert(a==b);
    for(int j=0;j<36;j++)if(j==8||j==13||j==15||j==20)
        assert(a[j]==(j==15||j==20?28:24));
    else assert(!a[j]);
    std::cout<<"plus-default safe first replies up,left,right,down=24 24 28 28\n";
}
int main(){upper(0);upper(1);lower(9);lower(18);upper(2);defaults();}
