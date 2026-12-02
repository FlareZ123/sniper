// Full rank-five quaternary complementary-nucleus family census.
// Field arithmetic, all Grassmannians and exact coset checker from LP checker.
#define main old_lp_main
#include "lp-star-obstruction-agent23.cpp"
#undef main
#include <map>
using V=vector<Vec>;
static V scale(const V& a,Vec c){V b;for(Vec x:a)b.push_back(prod(c,x));sort(b.begin(),b.end());return b;}
static V fs(const V&a,int m=2){V b;for(Vec x:a)b.push_back(power(x,m));sort(b.begin(),b.end());return b;}
static uint32_t ns(const V&a){uint32_t m=0;static map<Vec,int> idx; if(idx.empty()){int n=0;for(Vec x=1;x<R;x++)if(power(x,32)==x)idx[x]=n++;assert(n==31);}for(Vec x:a)if(x)m|=1u<<idx.at(power(x,33));return m;}
using Pair=pair<V,V>;
static vector<Vec> unit;
static Pair canon(const V&A,const V&B){
 // Normalize one nonzero vector of B to 1, up to multiplication of A by norm-one elements.
 Pair best={V{65535},V{65535}};V a=A,b=B;
 for(int f=0;f<10;f++,a=fs(a),b=fs(b)){
  for(Vec v:b){if(!v)continue;if(v!=min({v,prod(v,scalars[2]),prod(v,scalars[3])}))continue;
   V bb=scale(b,inv[v]);V aa0=scale(a,inv[v]);V aa={65535};for(Vec u:unit)aa=min(aa,scale(aa0,u));
   best=min(best,Pair{bb,aa});
  }
 }
 return best;
}
static set<Pair> enumerate(){for(Vec x:projReps())if(power(x,33)==1)unit.push_back(x);assert(unit.size()==11);
 vector<V>A3;for(auto& u:spaces)A3.push_back(V(u.elem.begin(),u.elem.end()));vector<uint32_t> masks;for(auto&a:A3)masks.push_back(ns(a));
 set<Pair> reps;uint64_t total=0;int bcnt=0;
 for(auto& L:lines){if(!binary_search(L.begin(),L.end(),Vec(1)))continue;bcnt++;V b(L.begin(),L.end());auto n=ns(b);for(int i=0;i<int(A3.size());i++)if(!(masks[i]&n)){total++;reps.insert(canon(A3[i],b));}}
 cout<<"B2 containing 1="<<bcnt<<" admissible pairs="<<total<<" orbit reps="<<reps.size()<<endl;
 assert(bcnt==85&&total==18150&&reps.size()==40);
 V b(scalars.begin(),scalars.end());sort(b.begin(),b.end());auto n=ns(b);int count4=0;
 for(Vec a:projReps()){V A;for(Vec z=0;z<R;z++)if(!tr[prod(a,z)])A.push_back(z);assert(A.size()==256);if(!(ns(A)&n)){count4++;reps.insert(canon(A,b));}}
 cout<<"B1 admissible pairs="<<count4<<" all reps="<<reps.size()<<endl;
 assert(count4==11&&reps.size()==41);
 return reps;
}
static vector<Line> linesReduced(){
 vector<Vec> Lstar;for(Vec x=1;x<R;x++)if(power(x,32)==x)Lstar.push_back(x);assert(Lstar.size()==31);
 vector<Line> out;
 for(const auto& C:lines){bool minimal=true;int eq=0;for(Vec c:Lstar){Line d=C;for(Vec& z:d)z=prod(c,z);sort(d.begin(),d.end());if(d==C)eq++;if(d<C){minimal=false;break;}}
   if(minimal){assert(eq==1);out.push_back(C);}}
 assert(out.size()==187);return out;
}
static void sharp(const V&A,const V&B,const vector<Line>& Cset,int num){
 // The opposite tensor: M_x(a+b)=a*x+b*x^32, linear over GF(4) in a+b.
 assert((ns(A)&ns(B))==0&&A.size()*B.size()==R);
 vector<Perm> maps(R);array<Vec,R> av{},bv{};array<bool,R> all{};
 for(Vec a:A)for(Vec b:B){Vec z=a^b;assert(!all[z]);all[z]=true;av[z]=a;bv[z]=b;}
 for(Vec x=1;x<R;x++){Vec z=power(x,32);array<bool,R> seen{};for(Vec y=0;y<R;y++){
   Vec w=prod(av[y],x)^prod(bv[y],z);assert(!seen[w]);seen[w]=true;maps[x][w]=y;}}
 for(const auto& C:Cset){Vec u=C[1],v=0;for(Vec z:C)if(z&&find(scalars.begin(),scalars.end(),prod(z,inv[u]))==scalars.end()){v=z;break;}assert(v);
   Perm P{};array<bool,R> sx{},sy{};for(const Perm& M:maps){Vec a=M[u],b=M[v];assert(!sx[a]&&!sy[b]);sx[a]=sy[b]=true;P[a]=b;}
   check(P,u,v,num,0);
 }
}
int main(int argc,char**argv){init();auto reps=enumerate();auto C=linesReduced();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):reps.size();assert(lo>=0&&hi<=int(reps.size())&&lo<hi);int n=0;
 for(auto& [b,a]:reps){int i=n++;if(i<lo||i>=hi)continue;uint64_t t=tests,p1=passes1,p2=passes2,p3=passes3;sharp(a,b,C,i);
 cout<<"rep="<<i<<" dims="<<(a.size()==64?3:4)<<","<<(b.size()==16?2:1)<<" tests="<<tests-t<<" pass1="<<passes1-p1<<" pass2="<<passes2-p2<<" pass3="<<passes3-p3<<endl;
 }
 assert(tests==uint64_t(hi-lo)*17344624&&full==0);
 cout<<"PASS no finite-high sharp star; reps="<<hi-lo<<" lines="<<inputs<<" tests="<<tests<<" pass1="<<passes1<<" pass2="<<passes2<<" pass3="<<passes3<<" full="<<full<<endl;
 return 0;
}
