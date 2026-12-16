// Standalone finite certificate verifier for odd six-colorability of 4-trees.
// g++ -O3 -std=c++17 verify4.cpp -o verify4 && ./verify4 catalog4-reps.txt
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using State=vector<Mask>;
static constexpr Mask rowmask=63, outmask=(1u<<24)-1;
static constexpr int k=4;
static uint64_t rng=0x9e3779b97f4a7c15ULL;
static uint64_t n_sample=0,n_full=0,n_reduced=0,n_catalog=0;
static Mask next_random(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return Mask(rng);}
static void require(bool b,const char*s){if(!b)throw runtime_error(s);}
static void normalize(State&s){sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());}
static unsigned row(Mask s,int i){return (s>>(6*i))&rowmask;}
// All masks in the catalog exclude the row's own boundary color. Catalog uses
// the compact five-bit-per-row encoding; decode to explicit six-bit rows.
static Mask decode(Mask code){require(code<(1u<<20),"catalog encoding");Mask s=0;for(int i=0;i<4;i++){Mask m=(code>>(5*i))&31;Mask below=m&((1u<<i)-1);Mask above=m>>i;s|=(below|(above<<(i+1)))<<(6*i);}return s;}
// True iff there is a tuple of at most one nonzero forbidden mask per row
// such that every candidate matches at least one forbidden mask in its row.
// Unassigned rows are denoted by 0 (which cannot be forbidden).
static bool cover(const State&s,array<unsigned,4>&forbidden){
    Mask witness=0;int best=5;bool uncovered=false;
    for(Mask v:s){bool hit=false;int count=0;for(int i=0;i<4;i++){unsigned m=row(v,i);if(forbidden[i]!=0&&forbidden[i]==m){hit=true;break;}if(!forbidden[i]&&m!=0)count++;}
        if(hit)continue;
        if(count==0)return false;
        if(count<best){best=count;witness=v;uncovered=true;if(best==1)break;}
    }
    if(!uncovered)return true;
    for(int i=0;i<4;i++){unsigned m=row(witness,i);if(forbidden[i]==0&&m!=0){forbidden[i]=m;bool result=cover(s,forbidden);forbidden[i]=0;if(result)return true;}}
    return false;
}
static bool robust(const State&s){array<unsigned,4> f{};return !cover(s,f);}
static bool root_good(Mask s){for(int i=0;i<4;i++)if(row(s,i)==(15u^(1u<<i)))return false;return true;}
// Embed child boundary in (0,1,2,3,x=4). The child omits root i.
// Its two unused colors map to the omitted root's color and spare color 5.
static Mask embed(Mask s,int omit){array<int,6> p{};int j=0;for(int a=0;a<5;a++)if(a!=omit)p[j++]=a;p[4]=omit;p[5]=5;Mask t=0;for(int b=0;b<4;b++){unsigned m=row(s,b),newmask=0;for(int c=0;c<6;c++)if(m&(1u<<c))newmask|=1u<<p[c];t|=newmask<<(6*p[b]);}return t;}
static Mask swap_unused(Mask s){Mask r=0;for(int i=0;i<4;i++){unsigned m=row(s,i);unsigned n=(m&15)|((m&16)<<1)|((m&32)>>1);r|=n<<(6*i);}return r;}
static void emit(State&s,Mask z){if(row(z,4)==15)return;Mask v=z&outmask;for(int i=0;i<4;i++)v^=16u<<(6*i);s.push_back(v);s.push_back(swap_unused(v));}
// Permute root vertices and their colors simultaneously, leaving colors 4,5 fixed.
static State permute(const State&state,const array<int,4>&p){State t;for(Mask s:state){Mask z=0;for(int i=0;i<4;i++){Mask m=row(s,i),newmask=m&48;for(int c=0;c<4;c++)if(m&(1u<<c))newmask|=1u<<p[c];z|=newmask<<(6*p[i]);}t.push_back(z);}normalize(t);return t;}
static bool dominated(const vector<State>&cat,const State&s){for(size_t i=1;i<cat.size();i++){const auto&t=cat[i];if(t.size()<=s.size()&&includes(s.begin(),s.end(),t.begin(),t.end()))return true;}return false;}
static bool verify_state(const vector<State>&cat,State&s){normalize(s);if(robust(s)){n_reduced++;return true;}if(dominated(cat,s)){n_catalog++;return true;}return false;}
// Sample *actual* attainable signatures as a speed optimization only. If a
// sampled subset is robust, its superset is robust. Otherwise use the exact
// Cartesian product. This is a deterministic proof check, not Monte Carlo.
static bool verify_branch(const vector<State>&cat,const array<const State*,4>&child){State s;s.reserve(256);for(int target:{16,64,256}){while((int)s.size()<target){Mask z=0;for(auto p:child)z^=(*p)[next_random()%p->size()];size_t old=s.size();emit(s,z);if(s.size()==old)s.push_back(UINT32_MAX);}State sample;for(Mask v:s)if(v!=UINT32_MAX)sample.push_back(v);normalize(sample);if(robust(sample)){n_sample++;n_reduced++;return true;}}
    n_full++;s.clear();for(Mask a:*child[0])for(Mask b:*child[1])for(Mask c:*child[2])for(Mask d:*child[3])emit(s,a^b^c^d);return verify_state(cat,s);
}
int main(int argc,char**argv){try{require(argc==2,"usage: verify4 catalog4-reps.txt");ifstream f(argv[1]);require(bool(f),"catalog open");vector<State>cat;string line;while(getline(f,line)){State s;istringstream ss(line);string token;while(getline(ss,token,','))if(!token.empty())s.push_back(decode(stoul(token)));require(!s.empty(),"empty state");normalize(s);array<int,4>p{0,1,2,3};do{State t=permute(s,p);if(find(cat.begin(),cat.end(),t)==cat.end())cat.push_back(move(t));}while(next_permutation(p.begin(),p.end()));}require(cat.size()==72,"catalog size");require(cat[0]==State{0},"empty object");for(size_t i=1;i<cat.size();i++){require(!robust(cat[i]),"catalog entry should be nonreducible");require(any_of(cat[i].begin(),cat[i].end(),root_good),"bad terminal root");for(size_t j=0;j<i;j++)require(cat[i]!=cat[j],"duplicate state");}
    const int n=cat.size();uint64_t unions=0,branches=0;
    // Identity unions with the empty object need no check.
    for(int i=1;i<n;i++)for(int j=i;j<n;j++){State s;for(Mask a:cat[i])for(Mask b:cat[j])s.push_back(a^b);require(verify_state(cat,s),"union closure");unions++;}
    vector<array<State,4>>em(n);for(int i=0;i<n;i++)for(int j=0;j<4;j++)for(Mask s:cat[i])em[i][j].push_back(embed(s,j));
    for(int a=0;a<n;a++){for(int b=0;b<n;b++)for(int c=0;c<n;c++)for(int d=0;d<n;d++){array<const State*,4>ch{&em[a][0],&em[b][1],&em[c][2],&em[d][3]};if(!verify_branch(cat,ch)){cerr<<"tuple "<<a<<","<<b<<","<<c<<","<<d<<"\n";throw runtime_error("branch closure");}branches++;}if((a+1)%12==0)cerr<<"first indices "<<a+1<<" / "<<n<<" ; branches "<<branches<<"\n";}
    require(branches==uint64_t(n)*n*n*n,"branch count");require(n_reduced+n_catalog==unions+branches,"accounting");
    cout<<"PASS catalog="<<n<<" unordered_nonempty_unions="<<unions<<" ordered_branches="<<branches<<" reduced="<<n_reduced<<" dominated="<<n_catalog<<" sample_certificates="<<n_sample<<" exact_products="<<n_full<<"\n";return 0;
}catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
