#include <bits/stdc++.h>
using namespace std;using I=__int128_t;
I readI(){string s;cin>>s;I a=0;for(char c:s)if(c!='-')a=a*10+c-'0';return s[0]=='-'?-a:a;}
string fmt(I a){if(!a)return"0";bool n=a<0;if(n)a=-a;string s;while(a){s+=char('0'+a%10);a/=10;}if(n)s+='-';reverse(s.begin(),s.end());return s;}
struct Edge{I cap;int to,next;};vector<Edge>e;vector<int>head,level,cur,q;
void add(int a,int b,I c){int p=e.size();e.push_back({c,b,head[a]});head[a]=p;e.push_back({0,a,head[b]});head[b]=p+1;}
bool bfs(int s,int t){fill(level.begin(),level.end(),-1);q.clear();q.push_back(s);level[s]=0;for(size_t i=0;i<q.size();i++){int u=q[i];for(int j=head[u];j>=0;j=e[j].next)if(e[j].cap>0&&level[e[j].to]<0){level[e[j].to]=level[u]+1;q.push_back(e[j].to);}}return level[t]>=0;}
I dfs(int u,int t,I f){if(u==t)return f;I got=0;for(int &j=cur[u];j>=0&&got<f;j=e[j].next){auto &a=e[j];if(a.cap>0&&level[a.to]==level[u]+1){I d=dfs(a.to,t,min(f-got,a.cap));a.cap-=d;e[j^1].cap+=d;got+=d;if(got==f)break;}}if(!got)level[u]=-1;return got;}
int main(){int h;cin>>h;I M=readI();assert(h>=1&&h<=20&&M>0);int N=1<<h,S=N,T=N+1;I base[21][21][21]{};I empty=readI();for(int a=1;a<=h;a++)for(int b=a;b<=h;b++)for(int j=1;j<=b-a+1;j++){int x,y,z;cin>>x>>y>>z;assert(a==x&&b==y&&j==z);base[a][b][j]=readI();}
 long long fac[21]={1};for(int i=1;i<=h;i++)fac[i]=fac[i-1]*i;
 vector<I>w(N);I pos=0,absum=0;for(int m=0;m<N;m++){int a=0,r=0,k=0;long long den=1;for(int j=1;j<=h;j++)if(m&(1<<(j-1))){if(r)den*=fac[j-r];else a=j;r=j;k++;}I x=m?base[a][r][k]:empty;I v=x/den+(x%den>0);w[m]=v;pos+=max(I(0),v);absum+=v<0?-v:v;}
 I inf=absum+1;head.assign(N+2,-1);level.resize(N+2);cur.resize(N+2);q.reserve(N+2);e.reserve(size_t(N)*(h+2)+8);
 for(int m=0;m<N;m++){if(w[m]>0)add(S,m,w[m]);else if(w[m]<0)add(m,T,-w[m]);for(int j=0;j<h;j++)if(!(m&(1<<j)))add(m,m|(1<<j),inf);}add(S,N-1,inf);add(0,T,inf);
 I flow=0;int phases=0;while(bfs(S,T)){cur=head;I x;while((x=dfs(S,T,inf))>0)flow+=x;phases++;if(phases%10==0)cerr<<"phase "<<phases<<" margin "<<fmt(pos-flow)<<endl;}
 cout<<"h="<<h<<" M="<<fmt(M)<<" upper="<<fmt(pos-flow)<<" phases="<<phases<<" vertices="<<N<<" edges="<<e.size()/2<<endl;
}
