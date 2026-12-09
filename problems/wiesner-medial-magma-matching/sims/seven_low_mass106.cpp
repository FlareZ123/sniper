#include <bits/stdc++.h>
using namespace std; const int m=7,a=12,R=9,CAP=347; using A=array<int,m>; using Mat=array<A,m>; int C(int x){return x*(x-1)/2;}
vector<A> patterns[m][10]; Mat g; A es; int target=11, maxSl=2,slbase; bool emit=false; uint64_t nodes[8]={},leaves=0,cheap=0,rankprune=0,starprune=0,canon=0,notcanon=0; vector<A> stab; int d0=0;
void makepat(int b,int z,int rem,A&v){if(z==m){if(!rem){v[b]=a-accumulate(v.begin(),v.end(),0)+v[b];patterns[b][a-v[b]].push_back(v);}return;}if(z==b){v[z]=0;makepat(b,z+1,rem,v);return;}for(int k=0;k<=2&&k<=rem;k++){v[z]=k;makepat(b,z+1,rem-k,v);}}
// max coordinate bounds at each rank, conditioned on mixed column marginals.
int regretBound(int slack){int up[m][a];int mx[m]; for(int z=0;z<m;z++){int d=0;for(int b=0;b<m;b++)d+=g[b][z]>0;mx[z]=a+d; for(int r=0;r<a;r++)up[z][r]=mx[z];}
 for(int r=0;r<a;r++)up[0][r]=6;up[0][1]=5; // at most one star-6 if all h>=4 (here h>=9)
 for(int k=1;k<=a;k++){
  int F[m][m],top[m][m+1];for(int z=0;z<m;z++){A v;for(int b=0;b<m;b++)F[b][z]=v[b]=max(0,g[b][z]-a+k);sort(v.rbegin(),v.rend());top[z][0]=0;for(int j=0;j<m;j++)top[z][j+1]=top[z][j]+v[j];}
  int pairs=C(k),colcost[m]={};for(int z=0;z<m;z++)for(int b=0;b<m;b++)colcost[z]+=C(F[b][z]);int sum=accumulate(colcost,colcost+m,0);
  for(int z=0;z<m;z++){
   if(pairs)up[z][k-1]=min(up[z][k-1],R-(sum-colcost[z]+pairs-1)/pairs);
   for(int b=0;b<m;b++){
    int v=0;for(int w=0;w<m;w++)if(w!=z)v+=top[w][min(m,g[b][w]+(w==0?m:0))];
    int c=R-(v+k-1)/k;
    if(c<g[b][z]+(z==0?m:0))up[z][k-1]=min(up[z][k-1],c);
   }
  }
 }
 int total=0;for(int z=0;z<m;z++){
  int local=0,prev=100;for(int r=0;r<a;r++){
   prev=min(prev,up[z][r]);int lo=r<g[z][z]?1:0,hi=prev;if(hi<lo)return 2*slack+1;
   int w[2*m+a],nn=0,neg=0;for(int b=0;b<m;b++)if(g[b][z])w[nn++]=2*(r-g[b][z]);w[nn++]=2*(r-1);for(int u=0;u<a;u++)if(u!=r)w[nn++]=r+u-6;
   sort(w,w+nn);for(int j=0;j<nn&&w[j]<0;j++)neg+=w[j];int best=INT_MAX,ss=0;for(int j=0;j<=min(hi,nn);j++){if(j>=lo)best=min(best,ss-neg);if(j<nn)ss+=w[j];}
   local+=best;if(local+total>2*slack)return local+total;
  }total+=local;
 }return total;
}
bool least(){for(auto const&p:stab){int v=0;for(int b=0;b<m&&!v;b++)for(int z=0;z<m;z++)if(g[p[b]][p[z]]!=g[b][z]){v=g[p[b]][p[z]]<g[b][z]?-1:1;break;}if(v<0)return false;}return true;}
// quick star cap test for s=5,6. At these s, all h_b>=5 in E=11, so H_b<=R-s.
bool feasibleStar(int z,int left,int s,A&h){if(z==m){if(left)return false;for(int b=0;b<m;b++){int v=s;for(int w=1;w<m;w++)v+=min(g[b][w],h[w]);if(v>R)return false; bool ok=false;for(int w=0;w<m;w++)if(g[b][w]&&h[w])ok=true;if(!ok)return false;}return true;}int c=R-s;for(int x=max(0,left-(m-z-1)*c);x<=min(c,left);x++){h[z]=x;if(feasibleStar(z+1,left-x,s,h))return true;}return false;}
void leaf(int D){leaves++;int slack=slbase-D;if(slack<1+d0){cheap++;return;} // star rank0 misses 1+d0 negative slots at least
 if(!least()){notcanon++;return;} canon++;
 if(regretBound(slack)>2*slack){rankprune++;return;}
 A h{};h[0]=6;int sc=feasibleStar(1,13,6,h)?6:5;if(sc==5){h[0]=5;if(!feasibleStar(1,14,5,h))sc=4;}
 if(7+d0-sc>slack){starprune++;return;}
 if(emit){cout<<target<<' '<<slack;for(auto&r:g)for(int v:r)cout<<' '<<v;cout<<'\n';}
}
void dfs(int b,int D){nodes[b]++;if(b==m){leaf(D);return;}
 for(auto const&v:patterns[b][es[b]]){int add=0;for(int z=0;z<m;z++)if(z!=b&&v[z]==2)add++;if(D+add>slbase)continue;int ds=(b!=0&&v[0]>0);if(d0+ds+1>slbase-D-add)continue;
  bool ok=true;for(int j=0;j<b&&ok;j++){int ov=0;for(int z=0;z<m;z++)ov+=min(g[j][z],v[z]);if(ov>2)ok=false;}if(!ok)continue;g[b]=v;d0+=ds;dfs(b+1,D+add);d0-=ds;
 }
}
int profiles=0;
void profile(int b,int rem,int base){if(b==m){if(rem||base>=CAP||CAP-base>maxSl)return;slbase=CAP-base;stab.clear();A p{};iota(p.begin(),p.end(),0);do{bool ok=true;for(int z=1;z<m;z++)if(es[z]!=es[p[z]])ok=false;if(ok)stab.push_back(p);}while(next_permutation(p.begin()+1,p.end()));profiles++;cerr<<"profile";for(int v:es)cerr<<' '<<v;cerr<<" S="<<slbase<<"\n";dfs(0,0);return;}for(int x=(b<=1?0:es[b-1]);x<=min(9,rem);x++){es[b]=x;profile(b+1,rem-x,base+C(a-x));}}
int main(int argc,char**){emit=argc>1;for(int b=0;b<m;b++)for(int e=0;e<=9;e++){A v{};makepat(b,0,e,v);}profile(0,target,0);cerr<<"profiles="<<profiles<<" nodes";for(auto x:nodes)cerr<<' '<<x;cerr<<" leaves="<<leaves<<" cheap="<<cheap<<" notcanon="<<notcanon<<" canon="<<canon<<" rankprune="<<rankprune<<" starprune="<<starprune<<" residual="<<canon-rankprune-starprune<<"\n";}
