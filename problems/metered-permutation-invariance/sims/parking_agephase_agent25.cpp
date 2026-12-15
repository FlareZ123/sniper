// Agent25: phase-aligned chronological buckets with exact low-site ages,
// anonymous spatial suffix, and signed common-completion count potentials.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <limits>
#include <memory>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using I=int64_t; using V=int16_t; using U=uint64_t;
constexpr int J=19,Q=6553,BS=6,E=9,CAP=(2*Q-1)<<(BS+E),SENT=32767;
constexpr U BAD=~U(0); constexpr uint32_t BAD32=~uint32_t(0);
int n,t,L,G,C,B,signum,H,divisor; U magic,offset; bool needrate;
int pc(unsigned m){return __builtin_popcount(m);}
int ctz(unsigned m){assert(m);return __builtin_ctz(m);}
inline V encode(int x){assert(signum*x>0&&abs(x)<=CAP);unsigned m=abs(x);assert(m>=unsigned(Q<<BS));int e=0;while(e<E&&m>=unsigned(Q<<(BS+e+1)))e++;unsigned step=1u<<(BS+e),a=(m+(signum<0?step-1:0))>>(BS+e),c=e*Q+a-Q;assert(c<=(E+1)*Q-1);return V(signum>0?int(c)-32768:32766-int(c));}
inline int decode(V v){assert(v!=SENT);unsigned c=signum>0?unsigned(int(v)+32768):unsigned(32766-int(v));assert(c<=(E+1)*Q-1);return signum*int((Q+c%Q)<<(BS+c/Q));}
void setdiv(int d){divisor=d;offset=U(CAP)*d;magic=d>1?UINT64_MAX/d+1:0;assert(2*(__uint128_t)CAP*d*d<(__uint128_t(1)<<64));}
inline V down(I z){I zz=z+I(offset);assert(zz>=0);U q=divisor>1?U((__uint128_t(zz)*magic)>>64):zz;I r=I(q)-CAP;assert(-CAP<=r&&r<=CAP);return encode(int(r));}
inline I rmin(int h,I slope){assert(0<=h&&h<=G);return h==G?G*slope:h*min(I(0),slope);}
struct Rate{I a=0,b=1;bool have=false;void add(I x,I y){x*=signum;y*=signum;assert(x>0&&y>0);if(!have||(signum>0?__int128(x)*b<__int128(a)*y:__int128(x)*b>__int128(a)*y)){a=x;b=y;have=true;}}
 void merge(const Rate&r){if(r.have&&(!have||(signum>0?__int128(r.a)*b<__int128(a)*r.b:__int128(r.a)*b>__int128(a)*r.b)))*this=r;}};
struct Board{
 int p; array<unsigned,J> group{}; vector<U> pat[J][J]; vector<U> off; U size=0; vector<V> val;
 Board(int p_,int first,bool scores):p(p_),off(1u<<L,BAD){ // first absolute arrival index (zero based)
  for(int a=0;a<p;a++)for(int z=0;z<p;z++)if((first+a)/B==(first+z)/B)group[a]|=1u<<z;
  for(int b=max(0,p-G);b<=min(p,L);b++)for(int ell=max(0,b-(L-C));ell<=min(b,C);ell++){
   auto &v=pat[b][ell];function<void(int,unsigned,U)> rec=[&](int j,unsigned unused,U code){
    if(j==b){v.push_back(code);return;}
    for(unsigned a=unused;a;){int z=ctz(a);rec(j+1,unused^(1u<<z),code|(U(z)<<(4*j)));a&=~(j<ell?(1u<<z):group[z]);}
   };rec(0,(1u<<p)-1,0);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());assert(v.size()<BAD32);
  }
  for(unsigned m=0;m<(1u<<L);m++){int b=pc(m),ell=pc(m&((1u<<C)-1));if(!pat[b][ell].empty()){off[m]=size;size+=pat[b][ell].size();}}
  if(scores)val.assign(size,encode(signum*CAP));
 }
 U canon(const int* a,int b,int ell)const{unsigned unused=(1u<<p)-1;U code=0;for(int j=0;j<b;j++){int z=a[j];assert(0<=z&&z<p);if(j>=ell)z=ctz(unused&group[z]);assert(unused>>z&1);unused^=1u<<z;code|=U(z)<<(4*j);}return code;}
 uint32_t rank(const int* a,int b,int ell)const{U z=canon(a,b,ell);auto &v=pat[b][ell];auto it=lower_bound(v.begin(),v.end(),z);assert(it!=v.end()&&*it==z);return uint32_t(it-v.begin());}
 U literal_rank(const vector<int>& queue)const{assert(int(queue.size())==p);unsigned m=0;int a[J],b=0,ell=0;for(int x=0;x<L;x++){auto it=find(queue.begin(),queue.end(),x);if(it!=queue.end()){m|=1u<<x;a[b++]=int(it-queue.begin());ell+=x<C;}}assert(off[m]!=BAD);return off[m]+rank(a,b,ell);}
};
// Masks of the same size and same sum modulo L cannot share a one-site
// extension. This permits parallel scatter-min without locks or atomics.
vector<unsigned> masks[J][J];
void make_masks(){for(unsigned m=0;m<(1u<<L);m++){int sum=0;for(unsigned a=m;a;a&=a-1)sum+=ctz(a);masks[pc(m)][sum%L].push_back(m);}}
struct Maps{vector<uint32_t> nw,old;};
struct Plan{
 Board *sur,*cur,*next;bool full; Maps hid[J][J],vis[J][J][2][J];
 Plan(Board&s,Board&c,Board&d,bool f):sur(&s),cur(&c),next(&d),full(f){assert(d.p==s.p+1&&c.p==s.p+int(f));
  // Surviving chronological blocks cannot split or merge under insertion.
  for(int a=0;a<s.p;a++)for(int z=0;z<s.p;z++){
   assert(bool(s.group[a]>>z&1)==bool(d.group[a]>>z&1));
   if(f)assert(bool(s.group[a]>>z&1)==bool(c.group[a+1]>>(z+1)&1));
  }
  for(int b=0;b<=min(s.p,L);b++)for(int ell=0;ell<=min(b,C);ell++)if(!s.pat[b][ell].empty()){
   if(s.p-b<G)map(hid[b][ell],b,ell,-1,false);
   for(int low=0;low<2;low++)if(low?ell<C:b-ell<L-C){int lo=low?0:ell,hi=low?ell:b;for(int j=lo;j<=hi;j++)map(vis[b][ell][low][j],b,ell,j,low);}
  }
 }
 void map(Maps&m,int b,int ell,int j,bool low){auto &v=sur->pat[b][ell];m.nw.resize(v.size());if(full)m.old.resize(v.size());int nb=b+(j>=0),ne=ell+(j>=0&&low);
  for(size_t a=0;a<v.size();a++){int q[J],qq[J];for(int k=0;k<b;k++)q[k]=(v[a]>>(4*k))&15;
   if(j<0){for(int k=0;k<b;k++)qq[k]=q[k];}
   else for(int k=0;k<nb;k++)qq[k]=k==j?sur->p:q[k-(k>j)];
   m.nw[a]=next->rank(qq,nb,ne);
   if(full){if(j<0){for(int k=0;k<b;k++)qq[k]=q[k]+1;}else for(int k=0;k<nb;k++)qq[k]=k==j?0:q[k-(k>j)]+1;m.old[a]=cur->rank(qq,nb,ne);}
  }
 }
 Rate apply(const vector<V>&nv,vector<V>&out,vector<I>*raw=nullptr){assert(nv.size()==next->size&&out.size()==cur->size);Rate all;
  #pragma omp parallel
  {
   Rate rr;
   for(int b=max(0,sur->p-G);b<=min(L,sur->p);b++)for(int color=0;color<L;color++){
    const auto &list=masks[b][color];
    #pragma omp for schedule(dynamic,1)
    for(size_t mi=0;mi<list.size();mi++){
     unsigned m=list[mi];U so=sur->off[m];if(so==BAD)continue;int ell=pc(m&((1u<<C)-1)),h=sur->p-b,k=0;int gap[J];const Maps*mp[J];const V*in[J];V*outp[J];const V*oldp[J];I*rawp[J];int prev=-1;
     for(unsigned a=((1u<<L)-1)^m;a;a&=a-1){int y=ctz(a),j=y-k;unsigned z=m|(1u<<y);if(k)gap[k-1]=y-prev;prev=y;mp[k]=&vis[b][ell][y<C][j];assert(!mp[k]->nw.empty());in[k]=nv.data()+next->off[z];if(full){assert(cur->off[z]!=BAD);outp[k]=out.data()+cur->off[z];oldp[k]=cur->val.data()+cur->off[z];if(raw)rawp[k]=raw->data()+cur->off[z];}k++;}
     if(k)gap[k-1]=L-prev;
     const Maps&hm=hid[b][ell];const V*far=h<G?nv.data()+next->off[m]:nullptr;V*ho=full&&h<G?out.data()+cur->off[m]:nullptr;const V*oldh=full&&h<G?cur->val.data()+cur->off[m]:nullptr;I*rh=raw&&full&&h<G?raw->data()+cur->off[m]:nullptr;
     size_t P=sur->pat[b][ell].size();
     for(size_t a=0;a<P;a++){
      I f=h<G?decode(far[hm.nw[a]]):0,z=G*f,w[J+1];w[0]=0;for(int j=0;j<k;j++){w[j+1]=decode(in[j][mp[j]->nw[a]]);z+=gap[j]*w[j+1];}
      I slope=w[k]-f,base=z+rmin(h,slope);
      if(!full){out[so+a]=down(base);if(raw)(*raw)[so+a]=base;continue;}
      if(h<G){uint32_t q=hm.old[a];I v=z+rmin(h+1,slope);if(needrate)rr.add(v,decode(oldh[q]));V a1=down(v);if(a1<ho[q])ho[q]=a1;if(raw)rh[q]=min(rh[q],v);}
      for(int j=0;j<k;j++){I d=w[j]-w[j+1],v=(j+1<k?base:z+rmin(h,slope+d))+gap[j]*d;uint32_t q=mp[j]->old[a];if(needrate)rr.add(v,decode(oldp[j][q]));V a1=down(v);if(a1<outp[j][q])outp[j][q]=a1;if(raw)rawp[j][q]=min(rawp[j][q],v);}
     }
    }
   }
   #pragma omp critical
   all.merge(rr);
  }
  return all;
 }
};
vector<unique_ptr<Board>> partial,full,survivor;vector<unique_ptr<Plan>> transient,cycle;
void prepare(){make_masks();for(int p=0;p<t;p++)partial.emplace_back(new Board(p,0,true));for(int r=0;r<B;r++){int end=(t+B-1)/B*B+r;full.emplace_back(new Board(t,end-t,true));survivor.emplace_back(new Board(t-1,end-t+1,false));}
 for(int p=0;p<t;p++)transient.emplace_back(new Plan(*partial[p],*partial[p],p+1<t?*partial[p+1]:*full[t%B],false));
 for(int r=0;r<B;r++)cycle.emplace_back(new Plan(*survivor[r],*full[r],*full[(r+1)%B],true));
}
Rate step(){Rate all;for(auto &p:transient)p->apply(p->next->val,p->cur->val);
 vector<V> saved;for(int r=0;r<B;r++){auto &p=*cycle[r];vector<V> out(p.cur->size,SENT);const auto&nv=(r==B-1&&B>1)?saved:p.next->val;all.merge(p.apply(nv,out));p.cur->val.swap(out);if(r==0&&B>1)saved.swap(out);}return all;
}
void extrema(int&mn,int&mx){mn=CAP+1;mx=-CAP-1;auto scan=[&](const vector<V>&v){int a=CAP+1,b=-CAP-1;
 #pragma omp parallel for reduction(min:a) reduction(max:b) schedule(static)
 for(size_t i=0;i<v.size();i++){int x=decode(v[i]);a=min(a,x);b=max(b,x);}mn=min(mn,a);mx=max(mx,b);};for(auto&p:partial)scan(p->val);for(auto&p:full)scan(p->val);}
void oracle(){// Independent literal queues, all phases; compare raw minimum and directed stored score.
 mt19937 gen(731);for(auto *list:{&partial,&full})for(auto &p:*list)for(auto &v:p->val)v=encode(signum*(CAP/4+int(gen()%(CAP/2))));setdiv(n);needrate=true;U cases=0;
 auto check=[&](Plan&p){vector<I> exact(p.cur->size,numeric_limits<I>::max()),raw=exact;vector<V> out(p.cur->size,SENT);vector<int> queue;function<void(unsigned)> rec=[&](unsigned used){if(int(queue.size())!=p.cur->p){for(int x=0;x<n;x++)if(!(used>>x&1)){queue.push_back(x);rec(used|(1u<<x));queue.pop_back();}return;}I val=0;for(int a=0;a<n;a++){int x=a;while(x>=0&&(used>>x&1))x--;if(x<0)continue;vector<int> next=queue;if(p.full)next.erase(next.begin());next.push_back(x);val+=decode(p.next->val[p.next->literal_rank(next)]);}U rank=p.cur->literal_rank(queue);exact[rank]=min(exact[rank],val);cases++;};rec(0);Rate got=p.apply(p.next->val,out,&raw),want;for(U i=0;i<p.cur->size;i++){assert(exact[i]!=numeric_limits<I>::max()&&raw[i]==exact[i]&&out[i]==down(exact[i]));if(p.full)want.add(exact[i],decode(p.cur->val[i]));}if(p.full)assert(got.have&&want.have&&__int128(got.a)*want.b==__int128(want.a)*got.b);};for(auto&p:transient)check(*p);for(auto&p:cycle)check(*p);printf("ORACLE PASS n=%d t=%d L=%d C=%d B=%d sign=%d literal=%llu\n",n,t,L,C,B,signum,(unsigned long long)cases);
}
int main(int argc,char**argv){assert(argc==8||argc==9);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);C=atoi(argv[4]);B=atoi(argv[5]);signum=atoi(argv[6]);H=atoi(argv[7]);G=n-L;assert(1<=t&&t<=12&&t<n&&n<=30&&1<=L&&L<=18&&L<=n&&0<=C&&C<=L&&1<=B&&B<=6&&abs(signum)==1&&H>=0);prepare();U f=0,s=0;for(auto&p:full)f+=p->size;for(auto&p:partial)s+=p->size;printf("n=%d t=%d L=%d C=%d B=%d sign=%d cap=%d full=%llu total=%llu agephase=1\n",n,t,L,C,B,signum,CAP,(unsigned long long)f,(unsigned long long)(f+s));fflush(stdout);if(argc==9){assert(string(argv[8])=="oracle"&&n<=8&&t<=5);oracle();return 0;}Rate rr;for(int h=0;h<=H;h++){int mn,mx;extrema(mn,mx);assert(mn>=-CAP&&mx<=CAP&&(signum>0?mn>0:mx<0));printf("h %d div %d min %d max %d empty %d rate %lld/%lld approx %.12f\n",h,h?divisor:0,mn,mx,decode(partial[0]->val[0]),(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);if(h==H)break;needrate=h>=15&&(h%5==0||h==H-1);setdiv(max(I(1),(n*I(max(abs(mn),abs(mx)))+CAP-1)/CAP));rr=step();}}
