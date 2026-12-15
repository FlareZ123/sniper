// Same exact branch-and-bound, fixed arrays and scalar top-q bounds.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;inline int pc(U x){return __builtin_popcountll(x);}inline int mod(int x){x%=17;return x<0?x+17:x;}using Set=array<int,4>;
vector<Set> reps(bool affine){vector<Set> out;for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){Set s={a,b,c,d};unsigned mask=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<d);bool ok=true;for(int k=1;k<=(affine?16:1)&&ok;k++)for(int t=0;t<17;t++){unsigned m=0;for(int x:s)m|=1u<<mod(k*x+t);if(m<mask){ok=false;break;}}if(ok)out.push_back(s);}return out;}
struct Solver{
 U f[4][17]{};int q[4],m,target;uint64_t nodes=0;set<U> supports;bool stop;
 int bound(U S,int j,int&num){int a=0,b=0,c=0,d=0,e=0;num=0;for(U x:f[j]){int k=pc(x&S);num+=k!=0;if(k>a){e=d;d=c;c=b;b=a;a=k;}else if(k>b){e=d;d=c;c=b;b=k;}else if(k>c){e=d;d=c;c=k;}else if(k>d){e=d;d=k;}else if(k>e)e=k;}return a+b+c+d+(q[j]==5?e:0);}
 bool dfs(U S,unsigned rem){nodes++;if(pc(S)<target)return false;int best=-1,bb=65;for(int j=0;j<m;j++)if(rem>>j&1){int n=0,v=bound(S,j,n);if(v<target)return false;if(n<=q[j]){rem^=1u<<j;continue;}if(v<bb){best=j;bb=v;}}
 if(best<0){if(!stop)supports.insert(S);return true;}if(stop&&__builtin_popcount(rem)==1)return true;
 rem^=1u<<best;pair<int,U>g[17];int sz=0;for(U x:f[best])if(x&S)g[sz++]={pc(x&S),x&S};sort(g,g+sz,greater<>());
 bool found=false;auto choose=[&](auto&&self,int start,int k,U u,int n)->bool{if(!k){bool x=dfs(u,rem);found|=x;return x&&stop;}if(start+k>sz)return false;for(int i=start;i+k<=sz;i++){int b=n;for(int j=0;j<k;j++)b+=g[i+j].first;if(b<target)break;if(self(self,i+1,k-1,u|g[i].second,n+g[i].first))return true;}return false;};choose(choose,0,q[best],0,0);return found;}
};
int main(int argc,char**argv){int target=atoi(argv[1]);bool stop=atoi(argv[2]);vector<int> times,qs;for(int i=3;i<argc;i+=2){times.push_back(atoi(argv[i]));qs.push_back(atoi(argv[i+1]));}auto A=reps(true),B=reps(false);assert(A.size()==11&&B.size()==140);uint64_t grids=0,nodes=0,witnesses=0,nsupport=0;
#pragma omp parallel for schedule(dynamic,32) reduction(+:grids,nodes,witnesses,nsupport)
for(int idx=0;idx<215600;idx++){
 auto a=A[idx/19600],b=B[idx/140%140],c=B[idx%140];Solver s;s.m=times.size();s.target=target;s.stop=stop;for(int j=0;j<s.m;j++)s.q[j]=qs[j];int i=0;
 for(int x:a)for(int y:b)for(int z:c){for(int k=0;k<s.m;k++){int t=times[k];int p=mod((1-t)*x+t*y+t*(t-1)*z);s.f[k][p]|=U(1)<<i;}i++;}grids++;
 if(s.dfs(~U(0),(1u<<s.m)-1)){witnesses++;
#pragma omp critical
 {for(U m:s.supports){nsupport++;cout<<"S";for(auto v:{a,b,c})for(int z:v)cout<<" "<<z;cout<<" "<<m<<"\n";}}}nodes+=s.nodes;}
 assert(grids==215600);cerr<<"GRIDS "<<grids<<" WITNESS "<<witnesses<<" SUPPORTS "<<nsupport<<" NODES "<<nodes<<"\n";if(stop&&witnesses)return 3;
}
