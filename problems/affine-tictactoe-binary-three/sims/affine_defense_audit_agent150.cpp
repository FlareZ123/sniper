// Agent 150: independent exact validator for the affine three-flat defense DAG.
// No search heuristics, author checker, or affine basis enumeration are imported.
#include <algorithm>
#include <array>
#include <charconv>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=std::uint32_t;
using Q=std::uint64_t;
static_assert(sizeof(U)==4 && sizeof(Q)==8);
using namespace std;
void need(bool b,const char* why){if(!b)throw runtime_error(why);}
U bit(unsigned p){need(p<32,"point out of range");return U(1)<<p;}
unsigned pc(U a){return __builtin_popcount(a);}
unsigned first(U a){need(a!=0,"empty bitset");return __builtin_ctz(a);}
Q number(const string& s){
    Q v=0;
    auto r=from_chars(s.data(),s.data()+s.size(),v,16);
    need(r.ec==errc{} && r.ptr==s.data()+s.size(),"malformed hexadecimal token");
    return v;
}
vector<U> winning_sets(){
    // Enumerate EVERY 8-subset of the 32-point board. A nonempty set F
    // is affine iff F-a is closed under addition, for any a in F.
    // In characteristic two, addition is XOR and 8 points imply dim=3.
    vector<U> f;
    Q inspected=0;
    for(Q x=255; x<(Q(1)<<32); ){
        ++inspected;
        U m=U(x);unsigned a=first(m);
        bool closed=true;
        for(U i=m;i&&closed;i&=i-1)
            for(U j=i;j;j&=j-1)
                if(!(m&bit(first(i)^first(j)^a))){closed=false;break;}
        if(closed)f.push_back(m);
        Q c=x&(~x+1),r=x+c;
        x=r|(((r^x)>>2)/c);
    }
    need(inspected==10518300 && f.size()==620,"flat census mismatch");
    array<int,32> incidence{};
    for(U m:f)for(U p=m;p;p&=p-1)++incidence[first(p)];
    for(int n:incidence)need(n==155,"point incidence mismatch");
    return f;
}
struct E {unsigned p;Q packed;};
struct Node {char type;vector<E> edges;};
Q successor(Q k,const E& e,bool maker){
    need(e.p<32 && e.packed<(Q(1)<<30),"invalid edge encoding");
    U a=U(k),b=U(k>>32),p=bit(e.p);
    need(!((a|b)&p),"occupied move");
    if(maker)a|=p;else b|=p;
    const unsigned origin=e.packed&31;
    // f(y)=o+Ly maps child coordinates to raw successor coordinates.
    // Build the inverse images of the two owned sets directly.
    U used=0,aa=0,bb=0;
    for(unsigned y=0;y<32;++y){
        unsigned x=origin;
        for(unsigned j=0;j<5;++j)
            if(y&(1u<<j))x^=(e.packed>>(5*(j+1)))&31;
        U bx=bit(x),by=bit(y);
        need(!(used&bx),"nonbijective affine map");
        used|=bx;
        if(a&bx)aa|=by;
        if(b&bx)bb|=by;
    }
    need(pc(aa)==pc(a)&&pc(bb)==pc(b),"cardinality transport mismatch");
    return (Q(bb)<<32)|aa;
}
int main(int argc,char** argv){
    try{
        need(argc==2,"usage: audit CERTIFICATE");
        auto flats=winning_sets();
        ifstream in(argv[1]);need(bool(in),"cannot open certificate");
        string line;need(bool(getline(in,line))&&line=="affine-mb-dag-v1","invalid header");
        unordered_map<Q,Node> nodes;
        array<vector<Q>,33> layers;
        while(getline(in,line)){
            istringstream row(line);
            string ks,t,ps,ms;
            need(bool(row>>ks>>t)&&t.size()==1,"malformed node");
            Q k=number(ks);U a=U(k),b=U(k>>32);
            need(!(a&b)&&pc(a)<=16&&pc(b)<=16,"illegal ownership");
            need(pc(a)==pc(b)||pc(a)==pc(b)+1,"illegal turn");
            Node n{t[0],{}};
            while(row>>ps){
                need(bool(row>>ms),"incomplete edge");
                Q p=number(ps);need(p<32,"invalid move token");
                n.edges.push_back({unsigned(p),number(ms)});
            }
            need(nodes.emplace(k,std::move(n)).second,"duplicate state");
            layers[pc(a|b)].push_back(k);
        }
        need(in.eof()&&nodes.count(0),"no valid root");
        // Establish winning-by-defense in descending occupancy, not by
        // trusting the generator's classifications or recursion.
        unordered_set<Q> safe;
        Q edges=0,nt=0,nm=0,nb=0;
        for(int occ=32;occ>=0;--occ)for(Q k:layers[occ]){
            U a=U(k),b=U(k>>32),free=~(a|b);
            auto const& n=nodes.at(k);
            for(U f:flats)need((f&a)!=f,"Maker already won");
            if(n.type=='T'){
                ++nt;
                need(n.edges.empty(),"terminal has edges");
                for(U f:flats)
                    need((f&b)||pc(f&~a)>16-pc(a),"unsafe terminal");
            }else{
                bool maker=pc(a)==pc(b);
                need(n.type==(maker?'M':'B'),"turn type mismatch");
                need(free!=0,"nonterminal full board");
                if(maker){++nm;need(n.edges.size()==pc(free),"Maker coverage count");}
                else{++nb;need(n.edges.size()==1,"Breaker reply count");}
                U seen=0;
                for(auto const& e:n.edges){
                    U p=bit(e.p);need(!(seen&p),"duplicate move");seen|=p;
                    Q child=successor(k,e,maker);
                    need(pc(U(child)|U(child>>32))==unsigned(occ+1),"incorrect rank");
                    need(safe.count(child),"missing or uncertified successor");
                    ++edges;
                }
                if(maker)need(seen==free,"incomplete universal branch");
            }
            safe.insert(k);
        }
        // Verify root-reachability separately, preventing unexplained padding.
        vector<Q> todo{0};unordered_set<Q> reached{0};
        for(size_t i=0;i<todo.size();++i){
            Q k=todo[i];auto const& n=nodes.at(k);
            for(auto const& e:n.edges){
                Q c=successor(k,e,n.type=='M');
                if(reached.insert(c).second)todo.push_back(c);
            }
        }
        need(safe.count(0)&&reached.size()==nodes.size(),"root or reachability failure");
        cout<<"PASS: exhaustive 8-subset closure census "<<flats.size()
            <<" flats; certified "<<safe.size()<<" states, "<<edges<<" transitions, "
            <<nt<<" terminals, "<<nm<<" Maker, "<<nb<<" Breaker\n";
    }catch(const exception& e){cerr<<"REJECT: "<<e.what()<<'\n';return 1;}
}
