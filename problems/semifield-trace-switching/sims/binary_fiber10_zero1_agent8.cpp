// Exact n=10 binary trace quotient, one common zero block.
// Depends on binary_fiber10_sparse_agent8.cpp in the same directory.
// g++ -std=c++17 -O3 -march=native -fopenmp fiber10_zero1.cpp -o fiber10_zero1
#define main sparse_main
#include "binary_fiber10_sparse_agent8.cpp"
#undef main
#include <set>
#include <immintrin.h>
#include <iomanip>

using Triple=std::array<int,3>;
struct Case{int id;Triple w;std::vector<Pos> p;};
// All positions are relative to the unique common zero, fixed at index zero.
// Anchor labels of equal local weight can be freely permuted.
Pos canon1(Pos p,Triple w){Pos best={33,33,33,0};for(int m=1,k=0;k<10;k++,m=m*2%33){Pos a={p[0]*m%33,p[1]*m%33,p[2]*m%33,0};for(int i=0;i<3;){int j=i+1;while(j<3&&w[j]==w[i])j++;std::sort(a.begin()+i,a.begin()+j);i=j;}best=std::min(best,a);}return best;}
// All patterns, or a smaller explicit covering based on the necessary number of weight-7 blocks.
Case makecase(int id,Triple w){std::set<Pos>s;auto add=[&](Pos p){assert(p[0]&&p[1]&&p[2]&&p[0]!=p[1]&&p[0]!=p[2]&&p[1]!=p[2]&&!p[3]);s.insert(canon1(p,w));};
 if(id==5||id==7){ // one weight-5 or weight-6 anchor, two weight-7; at least 11 or 12 weight-7 positions respectively.
  int groups=id==5?10:11;
  for(int a=1;a<33;a++){if(a!=canon1({a, a==1?2:1, a==3?4:3,0},w)[0])continue; // first coordinate canonical under G
   std::vector<std::vector<int>> g(groups);int z=0;for(int b=1;b<33;b++)if(b!=a)g[z++%groups].push_back(b);assert(z==31);
   for(auto &v:g)for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)add({a,v[i],v[j],0});
  }
 }else if(id==8){ // at least 16 weight-7 positions; partition 32 into 7 groups, some has >=3.
  std::vector<std::vector<int>>g(7);for(int a=1;a<33;a++)g[(a-1)%7].push_back(a);
  for(auto&v:g)for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)for(int k=j+1;k<(int)v.size();k++)add({v[i],v[j],v[k],0});
 }else if(id==3){ // exactly two weight-5, no weight-6, >=10 weight-7. Need 21 of remaining 30 positions.
  for(int a=1;a<33;a++)for(int b=a+1;b<33;b++){
   Pos p=canon1({a,b,(a!=1&&b!=1)?1:(a!=2&&b!=2)?2:3,0},w);if(p[0]!=a||p[1]!=b)continue;int n=0;
   for(int c=1;c<33;c++)if(c!=a&&c!=b&&n++<21)add({a,b,c,0});
  }
 }else{
  for(int a=1;a<33;a++)for(int b=1;b<33;b++)if(b!=a)for(int c=1;c<33;c++)if(c!=a&&c!=b)add({a,b,c,0});
 }
 return {id,w,std::vector<Pos>(s.begin(),s.end())};}
std::vector<Case> cases(){return {makecase(1,{5,5,5}),makecase(2,{5,5,6}),makecase(3,{5,5,7}),makecase(4,{5,6,6}),makecase(5,{5,7,7}),makecase(6,{6,6,6}),makecase(7,{6,7,7}),makecase(8,{7,7,7})};}
uint32_t cost[NT];
std::atomic<W> checks{0};
W triplepattern(Pos p,Triple w,bool simd){Interp r=interpolate(p);const auto&A=reps[w[0]];const auto&B=bywt[w[1]];const auto&C=bywt[w[2]];Data a,b,c;a.init(r,0,A);b.init(r,1,B);c.init(r,2,C);int rem[N],nr=0;for(int i=0;i<N;i++)if(std::find(p.begin(),p.end(),i)==p.end())rem[nr++]=i;assert(nr==29);int allowed=target-32*5-(w[0]+w[1]+w[2]-15);assert(allowed>=0);
 std::vector<U> cv[N];if(simd)for(int j=0;j<nr;j++){cv[j].resize((C.size()+15)&~size_t(15));for(int k=0;k<(int)C.size();k++)cv[j][k]=c.v[k][rem[j]];}
 for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){
  U v[N];for(int l=0;l<nr;l++)v[l]=a.v[i][rem[l]]^b.v[j][rem[l]];
  if(!simd){for(int k=0;k<(int)C.size();k++){int x=0;for(int l=0;l<nr;l++){x+=cost[v[l]^c.v[k][rem[l]]];if(x>allowed)break;}if(x<=allowed){relhits++;check(r,{A[i],B[j],C[k],0},160+w[0]+w[1]+w[2]-15+x);}}}
  else for(int k=0;k<(int)C.size();k+=16){__mmask16 m=k+16<=(int)C.size()?0xffff:((1u<<(C.size()-k))-1);__m512i acc=_mm512_setzero_si512();for(int l=0;l<nr&&m;l++){__m512i u=_mm512_xor_si512(_mm512_loadu_si512(cv[l].data()+k),_mm512_set1_epi32(v[l]));acc=_mm512_add_epi32(acc,_mm512_mask_i32gather_epi32(_mm512_setzero_si512(),m,u,cost,4));m&=_mm512_cmple_epu32_mask(acc,_mm512_set1_epi32(allowed));}while(m){int z=__builtin_ctz(m);m&=m-1;alignas(64) U ww[16];_mm512_store_si512(ww,acc);relhits++;check(r,{A[i],B[j],C[k+z],0},160+w[0]+w[1]+w[2]-15+ww[z]);}}
 }
 return W(A.size())*B.size()*C.size();}
// Verify each colored orbit cover for the only special constrained cases:
// partition coverage is by pigeonhole; ensure all first-anchor orbits and all pair orbits retained.
void coverchecks(){auto cs=cases();std::set<int>o;for(int a=1;a<33;a++){int mn=a;for(int k=1,m=2;k<10;k++,m=m*2%33)mn=std::min(mn,a*m%33);o.insert(mn);}assert(o.size()==4);for(int id:{5,7}){std::set<int>seen;for(Pos p:cs[id-1].p)seen.insert(p[0]);assert(seen==o);}std::set<std::array<int,2>>all,seen;for(int a=1;a<33;a++)for(int b=a+1;b<33;b++){Pos p=canon1({a,b,(a!=1&&b!=1)?1:(a!=2&&b!=2)?2:3,0},{5,5,7});all.insert({p[0],p[1]});}for(auto p:cs[2].p)seen.insert({p[0],p[1]});assert(all==seen);std::cout<<"one-zero colored orbit covers PASS\n";}
int main(int argc,char**argv){initfield();initouter();initlocal();initc();for(int a=1;a<NT;a++)cost[a]=wt[a]-5;cost[0]=1000;coverchecks();auto cs=cases();int id=argc>1?atoi(argv[1]):0;int lo=argc>2?atoi(argv[2]):0;int hi=argc>3?atoi(argv[3]):100000;bool simd=argc>4?atoi(argv[4]):true;if(!id){W tot=0;for(auto &c:cs){W n=W(c.p.size())*reps[c.w[0]].size()*bywt[c.w[1]].size()*bywt[c.w[2]].size();tot+=n;std::cout<<"case="<<c.id<<" patterns="<<c.p.size()<<" weights="<<c.w[0]<<c.w[1]<<c.w[2]<<" count="<<n<<"\n";}std::cout<<"total="<<tot<<"\n";return 0;}assert(id>=1&&id<=8);auto&c=cs[id-1];hi=std::min(hi,(int)c.p.size());assert(lo>=0&&lo<hi);W expected=W(hi-lo)*reps[c.w[0]].size()*bywt[c.w[1]].size()*bywt[c.w[2]].size();auto start=std::chrono::steady_clock::now();std::cout<<"case="<<id<<" patterns="<<c.p.size()<<" range="<<lo<<","<<hi<<" expected="<<expected<<" simd="<<simd<<"\n";std::cout.flush();
#pragma omp parallel for schedule(dynamic,1)
for(int k=lo;k<hi;k++){checks+=triplepattern(c.p[k],c.w,simd);}
assert(checks==expected);std::cout<<"COMPLETE case="<<id<<" range="<<lo<<","<<hi<<" count="<<checks<<" relaxed="<<relhits<<" hits="<<hits<<" best="<<best<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";}
