#include <bits/stdc++.h>
using namespace std;const int m=6;int n=17,a,cap,R=8;int C2(int x){return x*(x-1)/2;}
using H=array<int,m>;struct Opt{H h;int e,M;};vector<Opt> opts[m][2*(m-1)+1];const Opt *s[m];int e[m];vector<array<int,m>> perms;long long np=0,nn[m+1]={},leaves=0,orbits=0;map<int,long long> slackCounts;
int ov(const H&x,const H&y){int p=0;for(int z=0;z<m;z++)p+=min(x[z],y[z]);return p;}
int splitCost(int a){vector<int>w;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)w.push_back(i+j);sort(w.begin(),w.end());int q=a/m,b=a%m;int D=(m-b)*C2(q)+b*C2(q+1);q=C2(a)/m;b=C2(a)%m;return D+m*accumulate(w.begin(),w.begin()+q,0)+(b?b*w[q]:0);}
// simultaneous nonstar color/row relabeling
bool canonical(){for(auto &p:perms){H cur[m]{};for(int b=0;b<m;b++)for(int z=0;z<m;z++)cur[p[b]][p[z]]=s[b]->h[z];for(int b=0;b<m;b++){if(cur[b]<s[b]->h)return false;if(cur[b]>s[b]->h)break;}}return true;}
void rec(int i,int cost){nn[i]++;if(i==m){leaves++;if(!canonical())return;orbits++;slackCounts[cap-cost]++;for(int b=0;b<m;b++)for(int z=0;z<m;z++)cout<<s[b]->h[z]<<(b==m-1&&z==m-1?'\n':' ');return;}
 // Each offheavy entry is <=2, so the minimum number of 2s at mass e is max(0,e-5).
 int tail=0;for(int j=i+1;j<m;j++)tail+=C2(a-e[j])+max(0,e[j]-(m-1));
 for(auto&o:opts[i][e[i]]){if(cost+o.M+tail>cap)continue;bool ok=true;for(int j=0;j<i;j++)if(ov(o.h,s[j]->h)>2){ok=false;break;}if(!ok)continue;s[i]=&o;rec(i+1,cost+o.M);}}
void prof(int i,int cost,int E){if(E>2*m*(m+1)/4)return;if(i==m){if(cost>cap)return;np++;perms.clear();array<int,m>p;iota(p.begin(),p.end(),0);do{bool ok=true;for(int j=0;j<m;j++)if(e[p[j]]!=e[j])ok=false;if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));rec(0,0);return;}for(e[i]=(i<=1?0:e[i-1]);e[i]<=min(2*(m-1),a-3);e[i]++)prof(i+1,cost+C2(a-e[i])+max(0,e[i]-(m-1)),E+e[i]);}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)n=atoi(argv[1]);assert(n==17||n==18);a=n-m;cap=R*C2(a)-splitCost(a);for(int b=0;b<m;b++){for(int k=0;k<243;k++){int u=k;H h{};int ee=0,M=0;for(int z=0;z<m;z++)if(z!=b){h[z]=u%3;u/=3;ee+=h[z];M+=C2(h[z]);}h[b]=a-ee;if(h[b]<=2)continue;M+=C2(h[b]);opts[b][ee].push_back({h,ee,M});}}
prof(0,0,0);cerr<<"n="<<n<<" cap="<<cap<<" profiles="<<np<<" leaves="<<leaves<<" orbits="<<orbits<<" nodes=";for(auto u:nn)cerr<<u<<",";cerr<<"\nslack distribution ";for(auto [k,v]:slackCounts)cerr<<k<<":"<<v<<",";cerr<<endl;}
