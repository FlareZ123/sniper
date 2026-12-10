#include <array>
#include <algorithm>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <queue>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int MAXN=1152, WORDS=18;
using U=uint16_t;
struct Bits{array<uint64_t,WORDS>b{};void add(int g){b[g/64]|=1ull<<(g%64);}bool has(int g)const{return b[g/64]>>(g%64)&1;}bool operator==(const Bits&x)const{return b==x.b;}bool subset(const Bits&x)const{for(int j=0;j<WORDS;j++)if(b[j]&~x.b[j])return false;return true;}int size()const{int s=0;for(auto x:b)s+=__builtin_popcountll(x);return s;}int intersection(const Bits&x)const{int s=0;for(int j=0;j<WORDS;j++)s+=__builtin_popcountll(b[j]&x.b[j]);return s;}vector<U>elements()const{vector<U>v;for(int j=0;j<WORDS;j++){auto z=b[j];while(z){int i=__builtin_ctzll(z);v.push_back(j*64+i);z&=z-1;}}return v;}};
struct Hash{size_t operator()(const Bits&x)const{uint64_t h=0x9e3779b97f4a7c15ull;for(auto z:x.b){z^=z>>30;z*=0xbf58476d1ce4e5b9ull;z^=z>>27;z*=0x94d049bb133111ebull;z^=z>>31;h^=z+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);}return h;}};
struct Group{Bits b;vector<U>gens,els;};
int N,negI;vector<U>generators,mult,inverse;vector<int16_t>tr,mat;int scale;vector<Group>classes;vector<Bits>all;vector<int>allclass;unordered_map<Bits,int,Hash>seen;
U mul(int a,int b){return mult[a*N+b];}U co(int a,int b){return mul(mul(a,b),inverse[a]);}
Bits closure(const vector<U>&gs,vector<U>*els=nullptr){Bits b;b.add(0);vector<U>q{0};for(size_t i=0;i<q.size();i++)for(U g:gs){U y=mul(q[i],g);if(!b.has(y)){b.add(y);q.push_back(y);}}if(els)*els=move(q);return b;}
void addclass(Bits b,vector<U>gs,vector<U>els){if(seen.count(b))return;int id=classes.size();classes.push_back({b,move(gs),move(els)});size_t start=all.size();all.push_back(b);allclass.push_back(id);seen[b]=id;for(size_t i=start;i<all.size();i++){const auto xs=all[i].elements();for(U g:generators){Bits c;for(U x:xs)c.add(co(g,x));if(!seen.count(c)){seen[c]=id;all.push_back(c);allclass.push_back(id);}}}}
void enumerate(){Bits b;b.add(0);addclass(b,{},vector<U>{0});for(size_t i=0;i<classes.size();i++){
 Group h=classes[i];Bits skip=h.b;
 for(int g=1;g<N;g++)if(!skip.has(g)){
  // H*g and H*g^-1 yield the same generated subgroup.
  for(U a:h.els){skip.add(mul(g,a));skip.add(mul(inverse[g],a));}
  vector<U>gs=h.gens;gs.push_back(g);vector<U>els;Bits k=closure(gs,&els);if(!seen.count(k))addclass(k,gs,els);
 }
 if(i%100==0)cerr<<"enum "<<i<<"/"<<classes.size()<<" all "<<all.size()<<"\n";
}cerr<<"CLASSES "<<classes.size()<<" ALL "<<all.size()<<"\n";}
int fixdim(const Bits&b){int s=0;for(U x:b.elements())s+=tr[x];int n=b.size();assert(s%n==0);return s/n;}
bool irreducible(const Group&h){int s=0;for(U g:h.els)s+=tr[g]*tr[g]+tr[mul(g,g)];return s==2*(int)h.els.size();}
vector<Bits>signs(const Group&h){ // enumerate characters vanishing on involutions
 vector<U>gs;for(U g:h.els){U s=mul(g,g);if(s==0)gs.push_back(g);else gs.push_back(s);}Bits base=closure(gs);assert(base.subset(h.b));
 vector<Bits>kernels; vector<Bits>cosets; vector<U>qrep;Bits done;
 for(U g:h.els)if(!done.has(g)){Bits c;for(U a:base.elements()){U x=mul(g,a);c.add(x);done.add(x);}cosets.push_back(c);qrep.push_back(g);}int q=cosets.size();assert((q&(q-1))==0);if(q==1)return {};
 // Assign elementary abelian quotient coordinates by expanding independent generators.
 vector<int>coord(N,-1);vector<U>basis;vector<U>reps{0};for(U a:base.elements())coord[a]=0;
 for(U g:h.els)if(coord[g]<0){int k=reps.size();basis.push_back(g);for(int i=0;i<k;i++){U x=mul(reps[i],g);reps.push_back(x);for(U a:base.elements())coord[mul(x,a)]=k+i;}}
 assert((int)reps.size()==q);
 for(int mask=1;mask<q;mask++){Bits b;for(U g:h.els){assert(coord[g]>=0);if(!(__builtin_popcount(mask&coord[g])&1))b.add(g);}assert(b.size()*2==(int)h.els.size());kernels.push_back(b);}return kernels;
}
// All possible point stabilizers of nonzero vectors in H, conjugate duplicates not removed here.
vector<int>potential(const Group&h,const vector<int>&subs){vector<int>out;for(int ix:subs){auto&k=all[ix];int d=fixdim(k);if(d==0)continue; // Fix(k) has dimension d. Its pointwise stabilizer consists of g for which Fix(<k,g>) has dimension d.
  bool good=true;vector<U>ke=k.elements();
  // Average projector P_k; g fixes Fix(k) pointwise iff tr(g P_k)=dim Fix(k), since orthogonal.
  for(U g:h.els)if(!k.has(g)){int s=0;for(U x:ke)s+=tr[mul(g,x)];if(s==d*(int)ke.size()){good=false;break;}}
  if(good)out.push_back(ix);
 }return out;}
struct Grid{int m=-1,l=-1,kind=-1;};
Grid grid(const Group&h,const Bits&k,const vector<int>&subs){int n=h.els.size(),nk=k.size();for(int i:subs){auto&m=all[i];int nm=m.size();if(nm==n||nm==nk||!k.subset(m))continue; // nontrivial block partition
 // exact complement acting regularly on block system
 for(int j:subs){auto&l=all[j];int nl=l.size();if(nm*nl==n&&m.intersection(l)==1)return {i,j,0};
 // relative factorization over k
 if(nm*nl==n*nk&&k.subset(l)&&m.intersection(l)==nk)return {i,j,1};
 }
 }return {};
}
int main(int argc,char**argv){string file=argc>1?argv[1]:"f4.bin";ifstream f(file,ios::binary);U n,neg,r;f.read((char*)&n,2);f.read((char*)&neg,2);f.read((char*)&r,2);N=n;negI=neg;generators.resize(r);f.read((char*)generators.data(),2*r);mult.resize(N*N);f.read((char*)mult.data(),2*N*N);inverse.resize(N);f.read((char*)inverse.data(),2*N);tr.resize(N);f.read((char*)tr.data(),2*N);mat.resize(N*16);f.read((char*)mat.data(),2*N*16);U sc;f.read((char*)&sc,2);scale=sc;assert(f);
 enumerate();int irr=0,unsplit=0,cancel=0,allcases=0,gridcases=0,residual=0;ofstream res(file+".res");ofstream groups(file+".groups");
 for(size_t id=0;id<classes.size();id++){auto&h=classes[id];if(!irreducible(h))continue;irr++;auto ss=signs(h);if(ss.empty())continue;vector<int>subs;for(size_t i=0;i<all.size();i++)if(all[i].subset(h.b))subs.push_back(i);auto ks=potential(h,subs);groups<<"class "<<id<<" order "<<h.els.size()<<" gens";for(U g:h.gens)groups<<' '<<g;groups<<" signs "<<ss.size()<<" stabilizers "<<ks.size()<<"\n";
 for(size_t j=0;j<ss.size();j++){auto&ker=ss[j];unsplit++;bool zero=true;for(U g:h.els)if(!ker.has(g)&&mul(g,g)!=negI)zero=false;if(zero){cancel++;groups<<"  sign "<<j<<" cancellation\n";continue;}int cnt=0,rem=0;for(int ki:ks){auto&k=all[ki];if(!k.subset(ker))continue;allcases++;cnt++;auto gr=grid(h,k,subs);if(gr.kind!=-1){gridcases++;continue;}assert(h.els.size()==6*k.size() || h.els.size()==8*k.size());residual++;rem++;res<<"class "<<id<<" H "<<h.els.size()<<" kernel "<<ker.size()<<" sign "<<j<<" K "<<k.size()<<" gens";for(auto g:h.gens)res<<' '<<g;res<<"\nH";for(U g:h.b.elements())res<<' '<<g;res<<"\nker";for(U g:ker.elements())res<<' '<<g;res<<"\nK";for(U g:k.elements())res<<' '<<g;res<<"\n";}
 groups<<"  sign "<<j<<" cases "<<cnt<<" residual "<<rem<<"\n";
 }
 }
 cerr<<"IRR "<<irr<<" nonsplit "<<unsplit<<" cancellation "<<cancel<<" cases "<<allcases<<" grid "<<gridcases<<" residual "<<residual<<"\n";
}
