// Exhaustive zero-free degree-four trace quotients with a1 or a3 active.
// g++ -O3 -march=native -fopenmp -std=c++17
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std; using Mask=uint32_t;
struct Field {
 int q,p,h,Q,N,H; vector<uint16_t> halfAdd; vector<int> ex,lg;
 int add(int a,int b)const{return halfAdd[(a%H)*H+b%H]+H*halfAdd[(a/H)*H+b/H];}
 int powe(long long k)const{k%=N;if(k<0)k+=N;return ex[k];}
 int mul(int a,int b)const{return (!a||!b)?0:ex[lg[a]+lg[b]>=N?lg[a]+lg[b]-N:lg[a]+lg[b]];}
 int pw(int a,long long k)const{return a?powe(k*lg[a]):0;}
 explicit Field(int q_):q(q_){p=2;while(q%p)p++;h=0;int x=q;while(x%p==0)x/=p,h++;assert(x==1&&p%2&&q<=31);H=q*q;Q=H*H;N=Q-1;
  halfAdd.resize(H*H);for(int a=0;a<H;a++)for(int b=0;b<H;b++){int v=a,w=b,s=0,z=1;for(int k=0;k<2*h;k++,z*=p){s+=((v%p+w%p)%p)*z;v/=p;w/=p;}halfAdd[a*H+b]=s;}
  ex.resize(N);lg.resize(Q);int poly=0;for(int f=1;f<Q;f++){if(f%p==0)continue;vector<int> red(p);for(int t=1;t<p;t++){int y=f,z=1,s=0;for(int k=0;k<4*h;k++,z*=p){s+=((p-(t*(y%p))%p)%p)*z;y/=p;}red[t]=s;}
   int v=1,j=0;do{ex[j++]=v;v=add((v%(Q/p))*p,red[v/(Q/p)]);}while(v!=1&&v!=0&&j<N);if(j==N&&v==1){poly=f;break;}}
  assert(poly);for(int i=0;i<N;i++)lg[ex[i]]=i;lg[0]=-1;cerr<<"GF("<<Q<<") primitive polynomial low coefficients="<<poly<<" base "<<p<<"\n";
 }
};
struct Pair {int j;array<int,4> lam;int d1,d2;};
struct Search {
 Field F; int q,Q,N,H,M; vector<int> small,mid,si,mi; vector<uint8_t> add,mul,sub,neg,normadd,ok; vector<uint16_t> tr; vector<Mask> masks,uniq;vector<uint32_t> ids;vector<Mask> transform;vector<Pair> pairs;vector<int> hyper,outside;
 int A(int a,int b)const{return add[a*q+b];} int U(int a,int b)const{return mul[a*q+b];} int S(int a,int b)const{return sub[a*q+b];}
 explicit Search(int q_):F(q_),q(q_),Q(F.Q),N(F.N),H(F.H),M(H+1){
  si.assign(Q,-1);mi.assign(Q,-1);small={0};mid={0};for(int k=0;k<q-1;k++)small.push_back(F.powe(1LL*k*N/(q-1)));for(int k=0;k<H-1;k++)mid.push_back(F.powe(1LL*k*N/(H-1)));sort(small.begin(),small.end());sort(mid.begin(),mid.end());for(int i=0;i<q;i++)si[small[i]]=i;for(int i=0;i<H;i++)mi[mid[i]]=i;
  add.resize(q*q);mul.resize(q*q);sub.resize(q*q);neg.resize(q);for(int a=0;a<q;a++)for(int b=0;b<q;b++){add[a*q+b]=si[F.add(small[a],small[b])];mul[a*q+b]=si[F.mul(small[a],small[b])];assert(add[a*q+b]<q&&mul[a*q+b]<q);if(!add[a*q+b])neg[a]=b;}
  for(int a=0;a<q;a++)for(int b=0;b<q;b++)sub[a*q+b]=A(a,neg[b]);
  tr.resize(N);for(int k=0;k<N;k++){int t=F.add(F.ex[k],F.powe(1LL*k*H));assert(mi[t]>=0);tr[k]=mi[t];}
  vector<uint8_t> nm(H);for(int a=0;a<H;a++){int v=F.pw(mid[a],q+1);assert(si[v]>=0);nm[a]=si[v];}
  normadd.resize(H*H);for(int a=0;a<H;a++)for(int b=0;b<H;b++)normadd[a*H+b]=nm[mi[F.add(mid[a],mid[b])]];
  vector<uint8_t> square(q);for(int a=1;a<q;a++)square[U(a,a)]=1;int four=si[4%F.p];assert(four>=0);ok.resize(q*q);for(int c=0;c<q;c++)for(int a=0;a<q;a++)ok[c*q+a]=square[S(U(a,a),U(four,c))];
  masks.resize(q*q*q);ids.resize(q*q*q);unordered_map<Mask,int> mp;for(int cp=0;cp<q;cp++)for(int cm=0;cm<q;cm++)for(int c=0;c<q;c++){Mask m=0;for(int u=0;u<q;u++)if(ok[cp*q+A(c,u)]&&ok[cm*q+S(c,u)])m|=Mask(1)<<u;int i=(cp*q+cm)*q+c;masks[i]=m;auto it=mp.find(m);if(it==mp.end()){int id=uniq.size();uniq.push_back(m);mp[m]=id;ids[i]=id;}else ids[i]=it->second;}
  transform.resize(q*q*uniq.size());for(int k=1;k<q;k++)for(int off=0;off<q;off++){vector<Mask> perm(q);for(int u=0;u<q;u++)perm[A(U(k,u),off)]=Mask(1)<<u;for(int id=0;id<(int)uniq.size();id++){Mask m=uniq[id],z=0;while(m){int b=__builtin_ctz(m);m&=m-1;z|=perm[b];}transform[(k*q+off)*uniq.size()+id]=z;}}
  // Powers of a primitive (q^2+1)-th root have degree 4 over F_q.
  array<vector<int>,4> terms;for(int i=0;i<4;i++){terms[i].resize(q);int w=F.powe(1LL*i*(H-1));for(int a=0;a<q;a++)terms[i][a]=F.mul(small[a],w);}
  vector<int> coord(Q,-1);for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++){int w=F.add(F.add(terms[0][a],terms[1][b]),F.add(terms[2][c],terms[3][d]));assert(coord[w]<0);coord[w]=((d*q+c)*q+b)*q+a;}
  for(int j=0;j<M/2;j++){int w=F.powe(1LL*j*(H-1)),t=coord[w];Pair a;a.j=j;for(int i=0;i<4;i++){a.lam[i]=t%q;t/=q;}a.d1=(1LL*j*(1LL*q*q*q-1))%N;a.d2=(1LL*(j+M/2)*(1LL*q*q*q-1))%N;pairs.push_back(a);if(j<4){for(int i=0;i<4;i++)assert(a.lam[i]==(i==j?si[1]:0));}else if(!a.lam[3]){assert(a.lam[2]);hyper.push_back(j);}else outside.push_back(j);}
  cerr<<"q="<<q<<" mask types="<<uniq.size()<<" antipodal pairs="<<pairs.size()<<" hyperplane extra="<<hyper.size()<<"\n";
 }
 int code(int k,int b0,int d)const {int z=k==N?0:tr[k+d>=N?k+d-N:k+d];return normadd[b0*H+z];}
 Mask trans(int coeff,int off,uint32_t id)const{return transform[(coeff*q+off)*uniq.size()+id];}
 void run(){int reps=gcd(q-1,4);uint64_t grand=0;for(int r=0;r<reps;r++){
  vector<array<int,2>> b0(pairs.size());for(int j=0;j<(int)pairs.size();j++){int j0=pairs[j].j;b0[j][0]=tr[(r+1LL*j0*(q-1))%N];b0[j][1]=tr[(r+1LL*(j0+M/2)*(q-1))%N];}
  vector<int> active={0,1,2,3};for(int j:hyper)active.push_back(j);int outN=min((int)outside.size(),24);for(int i=0;i<outN;i++)active.push_back(outside[i]);int nh=hyper.size();
  vector<array<array<uint8_t,32>,4>> scaled(pairs.size());for(int j=0;j<(int)pairs.size();j++)for(int i=0;i<4;i++)for(int u=0;u<q;u++)scaled[j][i][u]=U(pairs[j].lam[i],u);
  uint64_t survivors=0,ccases=0,triples=0;double start=omp_get_wtime();
  #pragma omp parallel for schedule(dynamic,512) reduction(+:survivors,ccases,triples)
  for(int k=0;k<=N;k++){
   int codebase[128];assert(active.size()<=128);for(int i=0;i<(int)active.size();i++){int j=active[i];auto &P=pairs[j];int cp=code(k,b0[j][0],P.d1),cm=code(k,b0[j][1],P.d2);codebase[i]=(cp*q+cm)*q;}
   for(int c=0;c<q;c++){ccases++;Mask m0=masks[codebase[0]+c],m1=masks[codebase[1]+c],m2=masks[codebase[2]+c],m3=masks[codebase[3]+c];if(!m0||!m1||!m2||!m3)continue;
    uint32_t use[128];bool dead=false;for(int i=4;i<(int)active.size();i++){int x=codebase[i]+c;if(!masks[x]){dead=true;break;}use[i]=ids[x];}if(dead)continue;
    while(m0){int u0=__builtin_ctz(m0);m0&=m0-1;Mask mm1=m1;while(mm1){int u1=__builtin_ctz(mm1);mm1&=mm1-1;Mask mm2=m2;
      for(int i=4;i<4+nh&&mm2;i++){int j=active[i],off=A(scaled[j][0][u0],scaled[j][1][u1]);mm2&=trans(pairs[j].lam[2],off,use[i]);}
      while(mm2){int u2=__builtin_ctz(mm2);mm2&=mm2-1;triples++;Mask mm3=m3;
       for(int i=4+nh;i<(int)active.size()&&mm3;i++){int j=active[i],off=A(A(scaled[j][0][u0],scaled[j][1][u1]),scaled[j][2][u2]);mm3&=trans(pairs[j].lam[3],off,use[i]);}
       while(mm3){int u3=__builtin_ctz(mm3);mm3&=mm3-1;bool good=true;
        for(int j=0;j<(int)pairs.size();j++){auto &P=pairs[j];int v=A(A(scaled[j][0][u0],scaled[j][1][u1]),A(scaled[j][2][u2],scaled[j][3][u3]));int cp=code(k,b0[j][0],P.d1),cm=code(k,b0[j][1],P.d2);if(!(masks[(cp*q+cm)*q+c]&(Mask(1)<<v))){good=false;break;}}
        if(good){survivors++;
         #pragma omp critical
         {cerr<<"ODD SUPPORT EXCEPTION q="<<q<<" a1=g^"<<r<<" a3 log="<<k<<" c="<<c<<" coords="<<u0<<","<<u1<<","<<u2<<","<<u3<<"\n";}}
       }
      }
     }}
   }
  }
  cout<<"q="<<q<<" rep="<<r<<" a3="<<Q<<" c-cases="<<ccases<<" surviving triples="<<triples<<" zero-free tuples="<<survivors<<" seconds="<<omp_get_wtime()-start<<endl;grand+=survivors;
 }cout<<"RESULT q="<<q<<" normalized exceptions="<<grand<<endl;}
};
int main(int argc,char**argv){omp_set_num_threads(min(4,omp_get_max_threads()));for(int i=1;i<argc;i++){Search s(atoi(argv[i]));s.run();}}
