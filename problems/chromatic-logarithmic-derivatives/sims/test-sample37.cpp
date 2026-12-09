#define main prior_main
#include "sampled37.cpp"
#undef main
int main(){init();mt19937 rng(3737);int cases=0,strict=0,empty=0;I points=0;for(int trial=0;trial<800;trial++){
 Range R;Vec x0;int S=0;for(int i=0;i<B;i++){R.lo[i]=rng()%3;R.hi[i]=R.lo[i]+rng()%4;x0[i]=R.lo[i]+rng()%(R.hi[i]-R.lo[i]+1);S+=x0[i];}
 vector<pair<int,int>> caps;int ss[K];sums(x0,ss);for(int j=0;j<4;j++){int m=1+rng()%(K-1);caps.push_back({m,ss[m]+int(rng()%3)});}if(trial%10==0)caps.push_back({ALL,S-1});
 Pots P{};int idx=0,lo[K],hi[K];sums(R.lo,lo);sums(R.hi,hi);for(int m=0;m<K;m++){int n=ALL^m;if(pc(m)>pc(n)||(pc(m)==pc(n)&&m>n))continue;auto&p=P[idx++];p.m=m;p.l=max(lo[m],S-hi[n]);p.h=min(hi[m],S-lo[n]);I a=int(rng()%101)-50,b=int(rng()%101)-50,c=int(rng()%101)-50;for(int j=p.l;j<=p.h;j++)p.f[j]=a+b*j+c*j*j+(int(rng()%101)-50);}
 assert(idx==K/2);Vec x{};Z actual=-INF;auto visit=[&](auto&&self,int i,int left)->void{if(i==B){if(left)return;int s[K];sums(x,s);for(auto [m,c]:caps)if(s[m]>c)return;Z v=0;for(auto&p:P)v+=p.f[s[p.m]];actual=max(actual,v);points++;return;}for(x[i]=R.lo[i];x[i]<=R.hi[i]&&x[i]<=left;x[i]++)self(self,i+1,left-x[i]);};visit(visit,0,S);
 int n=min(S-sm(R.lo),sm(R.hi)-S);for(int k=2;k<=min(5,n);k++){
 Z a=sample37_bound(P,R,S,caps,k,true,true),b=sample37_bound(P,R,S,caps,k,true,false),c=sample37_bound(P,R,S,caps,k,false,true);assert(a==b&&a>=actual&&a<=c);cases++;strict+=a<c;empty+=a==-INF;}
 }cout<<"PASS "<<cases<<" bounds, "<<strict<<" strict conditional improvements, "<<empty<<" empty, "<<points<<" feasible points\n";}
