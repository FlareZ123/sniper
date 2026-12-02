// Two-coordinate sharding of the exact quotient verifier; no change to the sign tests.
#define main legacy_main
#include "rank5_quotient_fast_agent6.cpp"
#undef main
#include <numeric>
struct Task {int L,id,a,b,c,d;};
void visit(const Core&C,vector<int>&l,int pos,int M,ll&orbits,ll&simple,const Task&t){
 if(pos==C.p){++orbits;for(int x:C.words){int s=0;for(int j=0;j<C.p;++j)if(x>>j&1)s+=l[j];if(s<3)return;}++simple;++tests;
  H h=poly(C,l,M);Context ctx{&C,&l};
  if(!interval(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0,ctx)){++failed;cerr<<"L="<<L<<" FAIL "<<C.id<<" M="<<M<<":";for(int u:l)cerr<<" "<<u;cerr<<" h:\n";}return;
 }
 int lo=pos==0?t.a:pos==1?t.c:1,hi=pos==0?t.b:pos==1?t.d:2*L;
 for(int a=lo;a<=hi&&M+a+C.p-pos-1<=cap;++a){l[pos]=a;if(canonical(C,l,pos+1))visit(C,l,pos+1,M+a,orbits,simple,t);}
}
int main(int argc,char**argv){
 assert(argc==2);for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<=MAXM;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 ifstream in(argv[1]);int count;in>>brank>>count;assert(brank==4&&count==16);
 for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;assert(C.id==c);for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;cores.push_back(C);}
 Task t;while(cin>>t.L>>t.id>>t.a>>t.b>>t.c>>t.d){L=t.L;cap=55-L;assert(L>=6&&L<=13&&t.id>=0&&t.id<count&&t.a>=1&&t.a<=t.b&&t.b<=2*L&&t.c>=1&&t.c<=t.d&&t.d<=2*L);auto&C=cores[t.id];vector<int>l(C.p);ll orbits=0,simple=0,before=failed,n0=nodes,t0=tangent_pass,c0=cap_pass,b0=basis_pass,r0=range_builds;visit(C,l,0,0,orbits,simple,t);
  cout<<"TASK "<<L<<" "<<C.id<<" "<<t.a<<" "<<t.b<<" "<<t.c<<" "<<t.d<<" raw "<<orbits<<" simple "<<simple<<" failed "<<failed-before<<" nodes "<<nodes-n0<<" tangent "<<tangent_pass-t0<<" cap "<<cap_pass-c0<<" basis "<<basis_pass-b0<<" builds "<<range_builds-r0<<"\n"<<flush;}
 assert(cin.eof());cout<<"TOTAL tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" maxdepth "<<deepest<<"\n";return 0;
}
