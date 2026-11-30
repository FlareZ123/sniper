#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <numeric>
#include <vector>
using namespace std;
int p,s,inv[256],sig[20],tau[20],sol[20],best=10000,cs,ce;long long leaves=0,canon=0,rankok=0,distinct=0;vector<int> lens;vector<array<int,20>> central;int mod(int x){x%=p;return x<0?x+p:x;}
void genCentral(int at,array<int,20>&a){if(at==(int)lens.size()){central.push_back(a);return;}int st=0;for(int i=0;i<at;i++)st+=lens[i];int len=lens[at];for(int k=0;k<len;k++){for(int i=0;i<len;i++)a[st+i]=st+(i+k)%len;genCentral(at+1,a);}}
bool canonical(){for(auto &a:central){for(int i=0;i<s;i++){int j=0;while(a[j]!=i)j++;int q=a[tau[j]],r=tau[i];if(q<r)return false;if(q>r)break;}}return true;}
// The stated support and cofactor bounds imply unique normalization for any all-distinct solution.
int solve(){int M[20][20]={};int n=s-2;for(int i=0;i<s;i++){int coef[20]={};coef[i]++;coef[sig[i]]++;coef[tau[i]]-=2;for(int j=0;j<n;j++)M[i][j]=mod(coef[j+2]);M[i][n]=mod(-coef[1]);}
 int r=0;for(int c=0;c<n;c++){int pivot=r;while(pivot<s&&!M[pivot][c])pivot++;if(pivot==s)return -1;for(int j=c;j<=n;j++)swap(M[pivot][j],M[r][j]);int ip=inv[M[r][c]];for(int i=r+1;i<s;i++)if(M[i][c]){int z=M[i][c]*ip%p;for(int j=c+1;j<=n;j++)M[i][j]=mod(M[i][j]-z*M[r][j]);M[i][c]=0;}r++;}
 for(int i=r;i<s;i++)if(M[i][n])return 0;sol[0]=0;sol[1]=1;for(int i=n-1;i>=0;i--){int z=M[i][n];for(int j=i+1;j<n;j++)z-=M[i][j]*sol[j+2];sol[i+2]=mod(mod(z)*inv[M[i][i]]);}return 1;}
int eval(){int f[256],seen[256]={};for(int i=0;i<p;i++)f[i]=mod(-i);for(int i=0;i<s;i++)f[sol[i]]=mod(-sol[sig[i]]);int bad=0;for(int j=0;j<p;j++){int odd=0;for(int x=0;x<p;x++)if(seen[x]!=j+1){int y=x,l=0;do{seen[y]=j+1;l++;y=f[y]+j;if(y>=p)y-=p;}while(seen[y]!=j+1);odd+=l%2;}if(odd!=1&&++bad>=best)return bad;}if(bad<best){best=bad;fprintf(stderr,"p=%d s=%d best=%d leaves=%lld canonical=%lld rankok=%lld distinct=%lld labels=",p,s,bad,leaves,canon,rankok,distinct);for(int i=0;i<s;i++)fprintf(stderr,"%d,",sol[i]);fprintf(stderr," sigma=");for(int i=0;i<s;i++)fprintf(stderr,"%d,",sig[i]);fprintf(stderr," tau=");for(int i=0;i<s;i++)fprintf(stderr,"%d,",tau[i]);fprintf(stderr,"\n");}if(!bad){printf("WITNESS p=%d s=%d f=",p,s);for(int i=0;i<p;i++)printf("%d%s",f[i],i+1==p?"\n":",");exit(0);}return bad;}
void leaf(){leaves++;if(!canonical())return;canon++;int q=solve();if(q==-1)return;if(!q)return;rankok++;bool vis[256]={};for(int i=0;i<s;i++){if(vis[sol[i]])return;vis[sol[i]]=1;}distinct++;eval();}
void dfs(int i,unsigned used){if(i==s){leaf();return;}unsigned allow=((1u<<s)-1)&~(used|(1u<<i)|(1u<<sig[i]));while(allow){int j=__builtin_ctz(allow);allow&=allow-1;tau[i]=j;dfs(i+1,used|(1u<<j));}}
void types(int rem,int minlen,int even){if(!rem){if(even%2!=1)return;int a=0;for(int len:lens){for(int i=0;i<len;i++)sig[a+i]=a+(i+1)%len;a+=len;}central.clear();array<int,20> ca{};genCentral(0,ca);fprintf(stderr,"START p=%d s=%d type=",p,s);for(int len:lens)fprintf(stderr,"%d,",len);fprintf(stderr," central=%zu\n",central.size());dfs(0,0);fprintf(stderr,"ENDTYPE leaves=%lld canonical=%lld rankok=%lld distinct=%lld best=%d\n",leaves,canon,rankok,distinct,best);return;}for(int len=minlen;len<=rem;len++){lens.push_back(len);types(rem-len,len,even+(len%2==0));lens.pop_back();}}
int main(int argc,char**argv){if(argc!=4)return 2;p=atoi(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);if((p!=47&&p!=59&&p!=83)||lo<7||hi>12||lo>hi)return 2;for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;for(s=lo;s<=hi;s++)types(s,3,0);fprintf(stderr,"END p=%d leaves=%lld canonical=%lld rankok=%lld distinct=%lld best=%d\n",p,leaves,canon,rankok,distinct,best);}
