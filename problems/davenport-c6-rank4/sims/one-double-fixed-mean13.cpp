
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <algorithm>
#include <set>
#include <functional>
#include <tuple>
#include <cstdlib>
using namespace std;
using V=array<int,4>;
int mod(int x){x%=5;return x<0?x+5:x;}
int inv(int x){const int a[]={0,1,3,2,4};return a[x];}
int pm[4][4],tm[4][4][4];

void init(){
 int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pm[i][j]=pm[j][i]=k++;
 k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int l=j;l<4;l++){
   array<int,3> q{i,j,l};do{tm[q[0]][q[1]][q[2]]=k;}while(next_permutation(q.begin(),q.end()));k++;
 }
}
V add(V a,V b,int f=1){for(int i=0;i<4;i++)a[i]=mod(a[i]+f*b[i]);return a;}
V scale(V a,int f){for(int& x:a)x=mod(x*f);return a;}
int ell(int d,int i){return i==0||i==d?0:1;}
int rep(int d,int c){for(int i=0;i<4;i++)if(ell(d,i)==c)return i;abort();}
struct Sys{
 int n,rank=0;bool ok=true;
 vector<vector<int>> p;
 Sys(int n):n(n),p(n){}
 void row(vector<int> a){
   if(!ok)return;
   assert((int)a.size()==n+1);
   for(int& x:a)x=mod(x);
   for(int i=0;i<n;i++)if(a[i]){
     if(!p[i].empty()){
       int f=a[i];for(int j=i;j<=n;j++)a[j]=mod(a[j]-f*p[i][j]);
     }else{
       int f=inv(a[i]);for(int j=i;j<=n;j++)a[j]=mod(a[j]*f);
       p[i]=move(a);rank++;return;
     }
   }
   if(a[n])ok=false;
 }
 void enumerate(int lo,int i,vector<int>& x,const function<void(const vector<int>&)>& f)const{
   if(i<lo){f(x);return;}
   if(p[i].empty())for(int k=0;k<5;k++){x[i]=k;enumerate(lo,i-1,x,f);}
   else{
     int t=p[i][n];for(int j=i+1;j<n;j++)t-=p[i][j]*x[j];
     x[i]=mod(t);enumerate(lo,i-1,x,f);
   }
 }

};
void tri(vector<int>& r,int offset,V x,V y,V z,int f=1){
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)r[offset+tm[i][j][k]]+=f*x[i]*y[j]*z[k];
}
struct AB{
 V a,b,u,w,v;array<V,4>A,B;
 AB(array<int,5> rel){
   array<V,5> lab{};
   int p=rel[0]?0:1; assert(rel[p]==1);
   int d=0;
   for(int i=0;i<5;i++)if(i!=p)lab[i][d++]=1;
   for(int i=0;i<5;i++)if(i!=p)lab[p]=add(lab[p],lab[i],-rel[i]);
   a=lab[0];b=lab[1];u=lab[2];w=lab[3];v=lab[4];
   A={a,a,b,b};B={add(u,v),add(u,v,-1),w,w};
 }

};

const V zeroV{0,0,0,0};
void tradd(Sys& e,V a,V b,V c,int rhs){vector<int> r(21);tri(r,0,a,b,c);r[20]=rhs;e.row(r);}
void combine(Sys& e,initializer_list<tuple<V,V,V,int>> ts,int rhs){vector<int> r(21);for(auto [a,b,c,k]:ts)tri(r,0,a,b,c,k);r[20]=rhs;e.row(r);}
Sys Tbase(const AB& ab){
 auto [a,b,u,w,v,A,B]=ab;
 Sys e(20);
 tradd(e,a,a,b,1);tradd(e,a,b,b,1);tradd(e,u,u,w,1);tradd(e,u,w,w,1);
 for(int i=0;i<4;i++){V z{};z[i]=1;tradd(e,v,w,z,0);}
 tradd(e,a,b,v,0);
 return e;
}
// Affine functions of T giving LC and R_C0 on the five frame vectors a,b,u,w,v.
using Aff=array<vector<int>,5>;
Aff lcrows(const AB& ab){
 auto [a,b,u,w,v,A,B]=ab;
 Aff q;for(auto& r:q)r.resize(21);
 tri(q[0],0,u,w,b,-1);q[0][20]=1;
 tri(q[1],0,u,w,a,-1);q[1][20]=1;
 tri(q[2],0,a,b,w,-1);q[2][20]=1;
 tri(q[3],0,a,b,u,-1);q[3][20]=1;
 return q;
}
Aff rrows(const AB& ab){
 auto [a,b,u,w,v,A,B]=ab;
 Aff q;for(auto& r:q)r.resize(21);
 tri(q[0],0,w,w,a,-1);q[0][20]=1;
 tri(q[1],0,u,u,b,-1);tri(q[1],0,v,v,b,1);q[1][20]=1;
 tri(q[2],0,b,b,u,-1);q[2][20]=1;
 tri(q[3],0,a,a,w,-1);q[3][20]=1;
 tri(q[4],0,b,b,v,1);
 return q;
}
void affine_eq(Sys& e,const Aff& q,array<int,5> weights,int rhs){
 vector<int> r(21);for(int i=0;i<5;i++)for(int j=0;j<21;j++)r[j]+=weights[i]*q[i][j];
 r[20]=rhs-r[20];e.row(r);
}
Sys Tinitial(const AB& ab,array<int,5> rel,V t,const Sys& base,const Aff& lc,const Aff& rr){
 auto [a,b,u,w,v,A,B]=ab;
 Sys e=base;
 // Mean and good mixed entries for C's repeated group.
 tradd(e,a,u,t,0);tradd(e,a,w,t,1);tradd(e,b,u,t,1);tradd(e,b,w,t,0);tradd(e,b,v,t,0);
 // d=1, C singleton t, A pair in group 0 or 1.
 combine(e,{{a,a,t,1},{u,u,t,1},{v,v,t,-1}},1);
 combine(e,{{b,b,t,1},{w,w,t,1}},1);
 // d=1, C pair t,t, singleton A or B.
 combine(e,{{u,u,a,1},{v,v,a,-1},{t,t,a,1}},1);
 combine(e,{{w,w,b,1},{t,t,b,1}},1);
 combine(e,{{a,a,u,1},{t,t,u,1}},1);
 combine(e,{{a,a,v,1},{t,t,v,-1}},0);
 combine(e,{{b,b,w,1},{t,t,w,1}},1);
 // LC and R_C0 must be well-defined covectors on the quotient.
 affine_eq(e,lc,rel,0);affine_eq(e,rr,rel,0);
 // LC(t)=1, using the four nonpivot frame vectors as actual basis.
 array<int,5> wt{};int p=rel[0]?0:1,d=0;
 for(int i=0;i<5;i++)if(i!=p)wt[i]=t[d++];
 affine_eq(e,lc,wt,1);
 return e;
}

using Tensor=vector<int>;
V cov(const Tensor& T,V x,V y){
 V z{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)z[k]+=x[i]*y[j]*T[tm[i][j][k]];
 for(int& k:z)k=mod(k);
 return z;
}
int dotv(V x,V y){int s=0;for(int i=0;i<4;i++)s+=x[i]*y[i];return mod(s);}
int val(const Tensor& T,V x,V y,V z){return dotv(cov(T,x,y),z);}
void eq(Sys& e,V r,int rhs){vector<int> a{r[0],r[1],r[2],r[3],rhs};e.row(a);}
int evalaff(const vector<int>& r,const Tensor& T){
 int z=r[20];for(int i=0;i<20;i++)z+=r[i]*T[i];return mod(z);
}
V covaff(const Aff& q,const Tensor& T,array<int,5> rel){
 int p=rel[0]?0:1,d=0;V out{};for(int i=0;i<5;i++)if(i!=p)out[d++]=evalaff(q[i],T);
 return out;
}
bool independent3(V a,V b,V c){
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)
  if(mod(a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i])))return true;
 return false;
}
bool fullrank(const Tensor& T){
 Sys e(10);
 for(int i=0;i<4;i++){
   vector<int> r(11);
   for(int j=0;j<4;j++)for(int k=j;k<4;k++)r[pm[j][k]]=T[tm[i][j][k]];
   e.row(r);
 }
 return e.rank==4;
}
using Tuple=array<V,12>;
bool literal(const Tensor& T,const Tuple& y){
 for(int X=0;X<3;X++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)
   if(val(T,y[4*X+i],y[4*X+j],y[4*X+k])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)
   if(val(T,y[i],y[4+j],y[8+(i^j)])!=1)return false;
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){
   int s=0;for(int h=0;h<4;h++)s+=val(T,y[h],y[4+(j^h)],y[8+(k^h)]);
   if(mod(s)!=2)return false;
 }
 for(int Y=0;Y<3;Y++){
   int X=(Y+1)%3,Z=(Y+2)%3;
   for(int d=1;d<4;d++)for(int c=0;c<2;c++)for(int k=0;k<4;k++){
     int i=rep(d,c),j=rep(d,1^c^ell(d,k));
     if(mod(val(T,y[4*X+i],y[4*X+(i^d)],y[4*Y+k])+val(T,y[4*Z+j],y[4*Z+(j^d)],y[4*Y+(k^d)]))!=1)return false;
   }
 }
 return true;
}
vector<int> masks;
bool centered(const Tensor& T,const Tuple& y){
 V z{};for(V x:y)z=add(z,x);z=scale(z,3);
 Sys e(4);
 for(int m:masks){
   V v=z;for(int i=0;i<12;i++)if(m>>i&1)v=add(v,y[i],-1);
   eq(e,v,(m==0?1:m==4095?4:0)-val(T,v,v,v));
   if(!e.ok)return false;
 }
 return true;
}
int enc(V v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
using Key=array<int,12>;
Key norm(const Tuple& y){
 // Greedy actual column basis; keep row-reduced vectors with coordinates
 // in the original greedy independent columns.
 array<V,4> piv{},co{};
 array<int,4> active{};
 int n=0;Key k{};
 for(int i=0;i<12;i++){
   V z=y[i],c{};
   for(int j=0;j<4;j++)if(z[j]&&active[j]){
     int f=z[j];z=add(z,piv[j],-f);c=add(c,co[j],f);
   }
   if(z!=zeroV){
     assert(n<4);
     int j=0;while(!z[j])j++;
     // z = y[i] - basis*c, so its coordinates are e_n-c.
     V d=scale(c,-1);d[n]=1;
     int f=inv(z[j]);piv[j]=scale(z,f);co[j]=scale(d,f);active[j]=1;
     k[i]=(n==0?1:n==1?5:n==2?25:125);n++;
   }else k[i]=enc(c);
 }
 assert(n==4);return k;
}
Key canonical(const Tuple& y){
 Key best;best.fill(625);
 // The unique double row remains A. Common linear low-index
 // maps preserving difference 1 are identity and the shear fixing 1.
 for(int swap=0;swap<2;swap++)for(int shear=0;shear<2;shear++)for(int a=0;a<4;a++)for(int b=0;b<4;b++){
   Tuple z{};
   for(int r=0;r<3;r++)for(int i=0;i<4;i++){
     int rr=(swap&&r)?3-r:r;
     int j=i^((shear&&(i&2))?1:0)^(r==0?a:r==1?b:a^b);
     z[4*r+i]=y[4*rr+j];
   }
   best=min(best,norm(z));
 }
 return best;
}
struct Counts{
 uint64_t tests=0,systems=0,T=0,nonzeroP=0,sSystem=0,sp=0,rank=0,rMatch=0,literal=0,centered=0;
 void print()const{
   cerr<<"tests systems T nonzeroP sSystem sp rank rMatch literal centered\n";
   cerr<<tests<<" "<<systems<<" "<<T<<" "<<nonzeroP<<" "<<sSystem<<" "<<sp<<" "<<rank<<" "<<rMatch<<" "<<literal<<" "<<centered<<"\n";
 }
};
set<Key> keys;
void extend(const AB& ab,array<int,5> rel,V t,const Aff& lc,const Aff& rr,const Tensor& T,Counts& ct){
 ct.T++;
 auto [a,b,u,w,v,A,B]=ab;
 V au=cov(T,a,u),aw=cov(T,a,w),bu=cov(T,b,u),bw=cov(T,b,w);
 V av=cov(T,a,v),bv=cov(T,b,v),L=cov(T,u,w),P=cov(T,a,b);
 V aa=cov(T,a,a),bb=cov(T,b,b),uu=cov(T,u,u),ww=cov(T,w,w),vv=cov(T,v,v);
 V R0a=add(aa,ww,-1),R0b=add(add(bb,uu,-1),vv);
 // p satisfies good mixed, cross, d=1 difference, and T(p,t)=0.
 Sys ep(4);
 eq(ep,au,0);eq(ep,bw,0);eq(ep,av,0);eq(ep,bv,0);eq(ep,L,0);eq(ep,P,0);
 eq(ep,R0a,0);eq(ep,R0b,0);
 array<V,4> Ht{};
 for(int i=0;i<4;i++){V z{};z[i]=1;Ht[i]=cov(T,t,z);eq(ep,Ht[i],0);}
 if(ep.rank==4)return; // only p=0; all equations homogeneous
 ct.nonzeroP++;
 V LC=covaff(lc,T,rel),R0=covaff(rr,T,rel);
 Sys es(4);
 eq(es,au,1);eq(es,aw,0);eq(es,bu,0);eq(es,bw,1);eq(es,av,0);
 eq(es,P,1-dotv(L,t));eq(es,L,1-dotv(P,t));
 eq(es,add(aa,ww),1);eq(es,add(add(bb,uu),vv,-1),1);
 eq(es,LC,1);
 for(int i=0;i<4;i++)eq(es,Ht[i],LC[i]);
 if(!es.ok)return;
 ct.sSystem++;
 if(!fullrank(T))return;
 vector<int> pp(4),ss(4);
 ep.enumerate(0,3,pp,[&](const vector<int>& zp){
   V p{zp[0],zp[1],zp[2],zp[3]};if(p==zeroV)return;
   es.enumerate(0,3,ss,[&](const vector<int>& zs){
     ct.sp++;
     V s{zs[0],zs[1],zs[2],zs[3]};
     if(!independent3(s,t,p))return;
     ct.rank++;
     if(add(cov(T,s,s),cov(T,p,p),-1)!=R0)return;
     ct.rMatch++;
     Tuple y{a,a,b,b,add(u,v),add(u,v,-1),w,w,add(s,p),add(s,p,-1),t,t};
     if(!literal(T,y))return;
     ct.literal++;
     if(!centered(T,y))return;
     ct.centered++;
     keys.insert(canonical(y));
   });
 });
}
int main(int argc,char** argv){
 init();
 for(int m=0;m<4096;m++){
   int a=0;for(int i=0;i<12;i++)if(m>>i&1)a^=i+4;
   if(!a)masks.push_back(m);
 }
 assert(masks.size()==256);
 int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):744;
 Counts ct;int at=0;
 for(int h=0;h<6;h++)for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int k=0;k<5;k++){
   if(!i&&!j&&!k)continue;
   int ind=at++;if(ind<start||ind>=end)continue;
   array<int,5> rel{h==5?0:1,h==5?1:h,i,j,k};AB ab(rel);
   Sys base=Tbase(ab);if(!base.ok)continue;
   auto lc=lcrows(ab),rr=rrows(ab);
   for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){
     V t{a,b,c,d};if(t==zeroV)continue;ct.tests++;
     auto e=Tinitial(ab,rel,t,base,lc,rr);if(!e.ok)continue;
     ct.systems++;
     vector<int> T(20);
     e.enumerate(0,19,T,[&](const vector<int>& z){extend(ab,rel,t,lc,rr,z,ct);});
   }
 }
 assert(at==744);
 ct.print();
 cerr<<"keys "<<keys.size()<<"\n";
 for(auto k:keys){for(int i=0;i<12;i++)cout<<k[i]<<(i==11?'\n':' ');}
}
