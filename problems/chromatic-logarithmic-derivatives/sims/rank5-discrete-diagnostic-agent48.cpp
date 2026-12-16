#define main rank5_discrete_main
#include "discrete.cpp"
#undef main
// Test actual C++ support routine against exhaustive independent enumeration on generic signed systems.
int main(){init();auto cs=load("cores.txt");Worker w(cs.at(24),0,6,6,41,{1,2,3,4,5,6,7},41);w.err=0;mt19937 rng(481203);long long checks=0,accepted=0,old=0,extra=0,points=0,rev=0;
 for(int test=0;test<500;test++){
  Range R;for(int i=0;i<B;i++){R.lo[i]=rng()%3;R.hi[i]=R.lo[i]+1+rng()%5;}w.S=sm(R.lo)+1+rng()%(sm(R.hi)-sm(R.lo)-1);if(sm(R.hi)-w.S<w.S-sm(R.lo))rev++;int lo[K],hi[K];sums(R.lo,lo);sums(R.hi,hi);Pots P{};
  for(int j=0;j<K/2;j++){auto&p=P[j];p.m=w.reps[j];p.l=max(lo[p.m],w.S-hi[ALL^p.m]);p.h=min(hi[p.m],w.S-lo[ALL^p.m]);I a=int(rng()%101)-50,b=int(rng()%41)-20,c=int(rng()%11)-5,d=int(rng()%5)-2;for(int s=p.l;s<=p.h;s++){p.f[s]=a+b*s+c*s*s+(test%3==0?d*s*s*s:0)+(test%3==2?int(rng()%17)-8:0);}p.mx=*max_element(p.f+p.l,p.f+p.h+1);}
  Vec x{};I mx=INT64_MIN;auto rec=[&](auto&&self,int i,int left)->void{if(i==B){if(left)return;points++;I v=0;for(auto&p:P){int s=0;for(int j=0;j<B;j++)if(p.m>>j&1)s+=x[j];v+=p.f[s];}mx=max(mx,v);return;}for(int t=R.lo[i];t<=R.hi[i]&&t<=left;t++){x[i]=t;self(self,i+1,left-t);}};rec(rec,0,w.S);assert(mx!=INT64_MIN);
  I margin=1+rng()%5000;P[0].f[0]-=mx+margin;P[0].mx=P[0].f[0];auto ctr=w.center(R);bool prior=w.affinePass(P,R,ctr)||w.quadPass(P,R,ctr);old+=prior;bool any=false;for(int k:{2,3,4,5}){if(min(w.S-sm(R.lo),sm(R.hi)-w.S)<k)continue;checks++;bool pass=w.bernPass(P,R,k);accepted+=pass;any|=pass;}extra+=any&&!prior;
  // Now force a positive maximum. Every certificate must decline.
  P[0].f[0]+=margin+1;P[0].mx=P[0].f[0];for(int k:{2,3,4,5}){if(min(w.S-sm(R.lo),sm(R.hi)-w.S)<k)continue;checks++;assert(!w.bernPass(P,R,k));}
 }
 cout<<"systems 500 reverse "<<rev<<" exact points "<<points<<" tests "<<checks<<" negative accepted "<<accepted<<" old systems "<<old<<" new strict systems "<<extra<<" PASS\n";
}
