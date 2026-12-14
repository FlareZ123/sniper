// Exhaustive Boolean-upset matching certificate. C++20, no external libraries.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
vector<U> monotones(int n){vector<U>a{0,1};for(int i=0;i<n;++i){vector<U>b;for(U x:a)for(U y:a)if((x&y)==x)b.push_back(x|(y<<(1<<i)));a.swap(b);}return a;}
vector<int> essential(U f,int n){vector<int>E(1<<n,-1);for(int z=0;z<(1<<n);++z)if(f>>z&1){E[z]=0;for(int i=0;i<n;++i)if((z>>i&1)&&!(f>>(z^(1<<i))&1))E[z]|=1<<i;}return E;}
vector<int> minima(const vector<int>&E){vector<int>M;for(int z=0;z<(int)E.size();++z)if(E[z]==z)M.push_back(z);return M;}
vector<U> preds(const vector<int>&E){vector<U>R(E.size());for(int z=0;z<(int)E.size();++z)if(E[z]>=0){int e=E[z];for(int a=e;;a=(a-1)&e){R[z]|=U(1)<<((z^e)|a);if(!a)break;}}return R;}
int match(const vector<U>&R,int A){int N=R.size(),m=0;vector<int>mate(N,-1);U seen;auto aug=[&](auto&&self,int x)->bool{U choices=R[A|x]&~seen;while(choices){int y=countr_zero(choices);choices&=choices-1;if(seen>>y&1)continue;seen|=U(1)<<y;if(mate[y]<0||self(self,mate[y])){mate[y]=x;return true;}}return false;};for(int x=0;x<N;++x){seen=0;m+=aug(aug,x);}return m;}
int mixed(U f,int n,int cap){auto R=preds(essential(f,n));int m=0;for(int A=0;A<(1<<n);++A){m=max(m,match(R,A));if(m>cap)break;}return m;}
int easy(U f,int n){int m=popcount(f),all=(1<<n)-1;auto E=essential(f,n);for(int a:minima(E)){int s=0;for(int t=all^a;;t=(t-1)&(all^a)){s+=1<<popcount((unsigned)E[a|t]);if(!t)break;}m=max(m,s);}return m;}
U table(const vector<int>&M){U f=0;for(int z=0;z<64;++z)for(int m:M)if((z&m)==m)f|=U(1)<<z;return f;}
int permute(int z,const vector<int>&p){int m=0;for(int i=0;i<6;++i)if(z>>i&1)m|=1<<p[i];return m;}
vector<int> degrees(U f){vector<int>d(6);for(int m:minima(essential(f,6)))for(int i=0;i<6;++i)d[i]+=m>>i&1;return d;}
int pairMatching(U f,U g,int mask,int stop){auto ef=essential(f,6),eg=essential(g,6);vector<int>B;for(int i=0;i<6;++i)if(mask>>i&1)B.push_back(i);for(int i=6;(int)B.size()<6;++i)B.push_back(i);int N=1<<(12-popcount((unsigned)mask));vector<int>emb(64),proj(N);for(int i=0;i<64;++i)for(int j=0;j<6;++j)if(i>>j&1)emb[i]|=1<<B[j];for(int z=0;z<N;++z)for(int j=0;j<6;++j)if(z>>B[j]&1)proj[z]|=1<<j;
 vector<vector<int>>adj(N);for(int z=0;z<N;++z){int e=ef[z&63],h=eg[proj[z]];if(e<0||h<0)continue;h=emb[h];int l=z^e,r=z^h;for(int a=e;;a=(a-1)&e){for(int b=h;;b=(b-1)&h){adj[l|a].push_back(r|b);if(!b)break;}if(!a)break;}}
 for(auto&v:adj){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}vector<int>mate(N,-1),seen(N);int m=0,gen=0;auto aug=[&](auto&&self,int x)->bool{for(int y:adj[x])if(seen[y]!=gen){seen[y]=gen;if(mate[y]<0||self(self,mate[y])){mate[y]=x;return true;}}return false;};for(int x=0;x<N;++x){++gen;m+=aug(aug,x);if(m>=stop)return m;}return m;}
int main(){for(int n=1;n<=5;++n){int best=1<<n,count=0,total=0;for(U f:monotones(n))if(f){++total;int m=mixed(f,n,1<<n);if(m<best){best=m;count=0;}if(m==best)++count;}assert(best==(1<<(n-1))+1);cout<<n<<" nonempty="<<total<<" min="<<best<<" multiplicity="<<count<<endl;}
 auto a=monotones(5);long long total=0,pass=0;map<int,int>hist;set<U>weak;for(U x:a)for(U y:a)if((x&y)==x){U f=x|(y<<32);if(!f)continue;++total;if(popcount(f)>32||easy(f,6)>32)continue;++pass;int m=mixed(f,6,32);if(m>32)continue;++hist[m];weak.insert(f);auto M=minima(essential(f,6));for(int z:M)assert(popcount((unsigned)z)==4);for(int d:degrees(f))assert(d>=4);}
 assert(total==7828353&&pass==1747467&&weak.size()==511);assert((hist==map<int,int>{{29,11},{30,15},{31,165},{32,320}}));cout<<"6 nonempty="<<total<<" easy survivors="<<pass<<" weak histogram";for(auto [m,c]:hist)cout<<" "<<m<<":"<<c;cout<<endl;
 // Derive orbit representatives, rather than trusting a hard-coded list.
 set<U>remaining=weak;vector<U>reps;while(!remaining.empty()){U f=*remaining.begin();reps.push_back(f);auto M=minima(essential(f,6));vector<int>p(6);iota(p.begin(),p.end(),0);set<U>orb;do{vector<int>v;for(int z:M)v.push_back(permute(z,p));U g=table(v);assert(weak.count(g));orb.insert(g);}while(next_permutation(p.begin(),p.end()));for(U g:orb)assert(remaining.erase(g)==1);cout<<"orbit "<<hex<<f<<dec<<" size="<<orb.size()<<" M="<<mixed(f,6,64)<<endl;}assert(reps.size()==11);
 for(int s=5;s<=6;++s){int count=0,target=s==5?66:50;for(U f:reps){auto df=degrees(f);for(int mask=0;mask<64;++mask)if(popcount((unsigned)mask)==s){for(U g:weak){if(s==5){auto dg=degrees(g);bool low=false;int j=0;for(int i=0;i<6;++i)if(mask>>i&1){if(df[i]<=6&&dg[j]<=6)low=true;++j;}if(!low)continue;}++count;assert(pairMatching(f,g,mask,target)==target);}}}cout<<"shared="<<s<<" qualifying cases="<<count<<" each >= "<<target<<endl;}
}
