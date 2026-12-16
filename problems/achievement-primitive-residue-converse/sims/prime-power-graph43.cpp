// Exact residue-graph obstruction for primitive achievement-set tiles.
// C++17; arbitrary integer atom magnitudes are removed in the manuscript.
// Usage: ./primepower <base> [first-level-mask last-level-mask].
// Base 128 can be replayed as two ranges 1..93 and 95..125.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int fromLevel=1,toLevel=1000000;
template<int P,int K,int N> struct Search {
 using U=bitset<N>; int levels,target;U F;vector<int>A,choices;array<int,N/2+1>counts{};uint64_t nodes=0,leaves=0,bad=0;
 int vp(int a){int r=0;while(a%P==0){r++;a/=P;}return r;}
 U rot(const U &x,int a){return (x<<a)|(x>>(N-a));}
 // If the current sorted prefix is lexicographically decreased by a
 // unit multiplication (and independent sign normalization), no extension
 // can be the globally least representative of its symmetry orbit.
 bool canonical(){for(int i=1;i<(int)A.size();i++){int a=A[i];if(a==A[i-1]||a%P==0)continue;for(int r=1;r<=N/2;r++){int x=(a*r)%N;x=min(x,N-x);int z=counts[x]-counts[r];if(z>0)return false;if(z<0)break;}}return true;}
 void dfs(int lo,const U&S,const U&one,const U&forb){nodes++;int size=S.count();if(size==target){leaves++;if(one.none()){bad++;cerr<<"BAD p="<<P<<" k="<<K<<" levels="<<levels<<" A=";for(int a:A)cerr<<" "<<a;cerr<<endl;exit(1);}return;}assert(size<target);for(int i=lo;i<(int)choices.size();i++){int a=choices[i];U R=rot(S,a);if((R&forb).any())continue;U T=S|R;if(T==S){cerr<<"Invariant forbidden!"<<endl;exit(2);}U V=(one&~R)|(rot(one,a)&~S);A.push_back(a);counts[a]++;if(canonical())dfs(i,T,V,forb|rot(forb,a));counts[a]--;A.pop_back();}}
 void run(){uint64_t total=0,end=0;for(levels=1;levels<(1<<K)-1;levels+=2){if(levels<fromLevel||levels>toLevel)continue;target=1;for(int j=0;j<K;j++)if(levels>>j&1)target*=P;F.reset();choices.clear();for(int a=1;a<N;a++){if(vp(a)>=K||!(levels>>vp(a)&1))F.set(a);else if(a<=N/2)choices.push_back(a);}A={1};counts.fill(0);counts[1]=1;nodes=leaves=bad=0;U S(3);dfs(0,S,S,F|rot(F,1));cout<<P<<"^"<<K<<" levels="<<levels<<" target="<<target<<" nodes="<<nodes<<" leaves="<<leaves<<" bad="<<bad<<endl;total+=nodes;end+=leaves;}cout<<"TOTAL "<<P<<"^"<<K<<" "<<total<<" "<<end<<endl;}
};
int main(int argc,char**argv){if(argc==4){fromLevel=atoi(argv[2]);toLevel=atoi(argv[3]);argc=2;}for(int i=1;i<argc;i++){int v=atoi(argv[i]);switch(v){case 16:Search<2,4,32>().run();break;case 32:Search<2,5,64>().run();break;case 64:Search<2,6,128>().run();break;case 27:Search<3,3,81>().run();break;case 128:Search<2,7,256>().run();break;case 256:Search<2,8,512>().run();break;case 81:Search<3,4,243>().run();break;case 243:Search<3,5,729>().run();break;case 125:Search<5,3,625>().run();break;case 343:Search<7,3,2401>().run();break;default:return 1;}}}
