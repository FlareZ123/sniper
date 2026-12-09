// Uniform purely forcing square strategy with a two-outside-stone signature.
// Independent Agent66, standard C++20. No heuristic pruning.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <tuple>
#include <vector>
#include <unordered_map>
using namespace std;
using U=uint64_t;
struct Sig {
    vector<U> forbid,edge;U single=0;
    void norm(){for(auto*p:{&forbid,&edge}){sort(p->begin(),p->end());p->erase(unique(p->begin(),p->end()),p->end());}}
    auto operator<=>(const Sig&)const=default;
};
struct Mixed{U inside;vector<int> out;};
struct Key {U x,o;int r;bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(const Key&k)const{auto m=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);};return m(k.x)^rotl(m(k.o),21)^m(k.r);}};
struct Game{
    int R,A,N;U all;vector<U> sq;vector<Mixed> mixed;vector<int> outside;vector<Sig> one,two;uint64_t nodes=0;
    Game(int R_):R(R_),A(2*R-1),N(R*R),all(N==64?~0ull:(1ull<<N)-1){assert(R>=3&&R<=8);
        for(int i=0;i<A;++i)for(int j=0;j<A;++j)if(i>=R||j>=R)outside.push_back(i*A+j);
        for(int i=0;i<A;++i)for(int j=0;j<A;++j)for(int d=1;i+d<A&&j+d<A;++d){Mixed m{};for(auto [a,b]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(a<R&&b<R)m.inside|=1ull<<(a*R+b);else m.out.push_back(a*A+b);}if(m.out.empty())sq.push_back(m.inside);else if(m.inside){assert(m.out.size()>=2);mixed.push_back(m);}}
        set<Sig> s1,s2;s1.insert(Sig{});s2.insert(Sig{});
        for(int p:outside)s1.insert(signature(p,-1));
        for(size_t i=0;i<outside.size();++i)for(size_t j=i+1;j<outside.size();++j)s2.insert(signature(outside[i],outside[j]));
        // If at least one of the outside stones is beyond B_A, there can be
        // at most one inner hazard and no mixed square with two inner and that far corner.
        // Pessimistically permit ANY hazard, independently of coordinates.
        for(auto s:s1){s2.insert(s);for(int c=0;c<N;++c){auto z=s;z.single|=1ull<<c;s2.insert(z);}}
        one.assign(s1.begin(),s1.end());two.assign(s2.begin(),s2.end());
        cout<<"R "<<R<<" A "<<A<<" inner squares "<<sq.size()<<" mixed "<<mixed.size()<<" one signatures "<<one.size()<<" two signatures "<<two.size()<<endl;
    }
    Sig signature(int p,int q){Sig s;for(auto&m:mixed){int k=count(m.out.begin(),m.out.end(),p)+count(m.out.begin(),m.out.end(),q);int in=popcount(m.inside);if(in==2){if(k==1)s.forbid.push_back(m.inside);else if(k==2)s.edge.push_back(m.inside);}else if(in==1&&k==2)s.single|=m.inside;}s.norm();return s;}
    U complete(U x,U o){U c=0;for(U s:sq)if(!(s&o)){U w=s&~x;if(has_single_bit(w))c|=w;}return c;}
    bool won(U p){for(U s:sq)if((s&p)==s)return true;return false;}
    bool force(U x,U o,int r,const Sig&s,unordered_map<Key,bool,Hash>&memo){++nodes;assert(!(x&o));if(won(o))return false;for(U e:s.edge)if((e&o)==e)return false;if(won(x))return true;if(r<=0)return false;if(complete(x,o))return true;if(r==1)return false;
        if(s.single&o)return false;for(U e:s.forbid)if((e&o)==e)return false;
        U co=complete(o,x);for(U e:s.edge)if(has_single_bit(e&o)&&!(e&x))co|=e&~o;
        if(co&&!has_single_bit(co))return false;
        Key k{x,o,r};auto it=memo.find(k);if(it!=memo.end())return it->second;
        U legal=all&~(x|o);if(co)legal&=co;// iterate all legal forcing moves
        while(legal){U c=legal&-legal;legal^=c;U t=complete(x|c,o);if(!t)continue;if(!has_single_bit(t))return memo[k]=true;if(force(x|c,o|t,r-1,s,memo))return memo[k]=true;}
        return memo[k]=false;
    }
    bool test(U x,U o,int r,const Sig&s){unordered_map<Key,bool,Hash>m;return force(x,o,r,s,m);}
    bool inner_first(int a,int b,int z,int turns){if(z==a||z==b)return false;U x=(1ull<<a)|(1ull<<b),o=1ull<<z;Sig e;U legal=all&~(x|o);while(legal){U t=legal&-legal;legal^=t;if(!test(x,o|t,turns-2,e))return false;}for(auto&s:one)if(!test(x,o,turns-2,s))return false;return true;}
    bool outer_first(int a,int b,int turns){U x=(1ull<<a)|(1ull<<b),legal=all&~x;while(legal){U t=legal&-legal;legal^=t;for(auto&s:one)if(!test(x,t,turns-2,s))return false;}for(auto&s:two)if(!test(x,0,turns-2,s))return false;return true;}
    // Exact finite-board test, with no outside marks or abstractions.
    bool finiteFirst(int a,int b,int z,int turns,unordered_map<Key,bool,Hash>&memo){
        if(z==a||z==b)return false;U x=(1ull<<a)|(1ull<<b),o=1ull<<z;
        U legal=all&~(x|o);Sig e;
        while(legal){U t=legal&-legal;legal^=t;if(!force(x,o|t,turns-2,e,memo))return false;}return true;
    }
    void finiteOpening(int turns){
        unordered_map<Key,bool,Hash> memo;int wins=0;
        for(int a=0;a<N;++a){bool ok=true;for(int z=0;z<N&&ok;++z)if(z!=a){bool good=false;for(int b=0;b<N&&!good;++b)if(b!=a&&b!=z)good=finiteFirst(a,b,z,turns,memo);if(!good)ok=false;}if(ok){++wins;cout<<"WINNING opening "<<a/R<<","<<a%R<<endl;}}
        cout<<"FINITE R "<<R<<" turns "<<turns<<" winning openings "<<wins<<" nodes "<<nodes<<endl;
        assert(wins==0);
    }
    void finitePairs(){
        int turns=(N+1)/2,best=-1;uint64_t before=nodes;Sig e;
        for(int a=0;a<N;++a)for(int b=a+1;b<N;++b){
            unordered_map<Key,bool,Hash> memo;U x=(1ull<<a)|(1ull<<b);U avail=all&~x,bad=0;
            for(int z=0;z<N;++z){U o=1ull<<z;if(!(avail&o)||(bad&o))continue;U legal=avail&~o;
                while(legal){U t=legal&-legal;legal^=t;if(!force(x,o|t,turns-2,e,memo)){bad|=o|t;break;}}
            }
            int safe=popcount(avail&~bad);if(safe>best){best=safe;cout<<"BEST "<<a/R<<","<<a%R<<" "<<b/R<<","<<b%R<<" safe "<<safe<<endl;}
        }
        cout<<"PAIR MAX "<<best<<" / "<<N-2<<" nodes "<<nodes-before<<endl;assert(best==30);
    }
    void check(int a,int b,int turns){
        uint64_t before=nodes;vector<int>bad;
        for(int z=0;z<N;++z)if(z!=a&&!inner_first(a,b,z,turns))bad.push_back(z);
        assert(outer_first(a,b,turns));
        cout<<"DEFAULT "<<a/R<<","<<a%R<<" -> "<<b/R<<","<<b%R<<" turns "<<turns<<" outside PASS bad";
        for(int z:bad)cout<<" "<<z/R<<","<<z%R;cout<<" nodes "<<nodes-before<<endl;
        vector<pair<int,int>> fixed;
        if(R==6&&a==14&&b==15&&turns==9){
            // (1,2),(1,3): south; (2,3): west; (3,2),(3,3): north.
            fixed={{8,20},{9,20},{15,13},{20,8},{21,8}};
        }else if(R==7&&a==24&&b==25&&turns==8){
            fixed={{8,17},{10,17},{11,17},{17,31},{18,23},{22,23},
                   {25,23},{31,17},{32,17},{36,23},{38,31},{39,17}};
        }else assert(false&&"Only the two specified uniform strategies are certified.");
        assert(fixed.size()==bad.size());
        for(size_t i=0;i<fixed.size();++i){auto[z,c]=fixed[i];assert(z==bad[i]);assert(c!=a&&c!=z&&inner_first(a,c,z,turns));cout<<"EXCEPTION "<<z/R<<","<<z%R<<" -> "<<c/R<<","<<c%R<<" PASS"<<endl;}
        cout<<"UNIFORM PASS R "<<R<<" turns "<<turns<<" exceptions "<<bad.size()<<endl;
    }
};
int main(int argc,char**argv){
    if(argc==1){
        {Game g(5);g.finiteOpening(13);}
        {Game g(6);g.finiteOpening(8);g.finitePairs();g.check(14,15,9);}
        {Game g(7);g.check(24,25,8);}
        cout<<"ALL CHECKS PASS"<<endl;return 0;
    }
    if(argc!=3)return 2;int R=atoi(argv[1]);Game g(R);string mode=argv[2];
    if(mode=="finite")g.finiteOpening(R==5?13:8);
    else if(mode=="pairs")g.finitePairs();
    else if(mode=="uniform")g.check(R==6?14:24,R==6?15:25,R==6?9:8);
    else return 2;
}
