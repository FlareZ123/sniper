#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int start=1;int p,c,slack,f[64],cnt[64][32],dups[64],pcnt[64];Mask used[64],full;
vector<pair<int,int>> pairs[64];uint64_t nodes=0,dead=0,checks=0;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
Mask rot(Mask x,int n){return ((x<<n)|(x>>(c-n)))&full;}
void put(int i,int v){f[i]=v;for(int j=start;j<p;j++)if(j!=i&&f[j]>=0){int u=(i+j)%p;if(!u)continue;int z=(v+f[j])%c;if(cnt[u][z]++)dups[u]++;else used[u]|=Mask(1)<<z;pcnt[u]++;}}
void unput(int i){int v=f[i];for(int j=start;j<p;j++)if(j!=i&&f[j]>=0){int u=(i+j)%p;if(!u)continue;int z=(v+f[j])%c;if(--cnt[u][z])dups[u]--;else used[u]&=~(Mask(1)<<z);pcnt[u]--;}f[i]=-1;}
Mask sumset(Mask a,Mask b){Mask z=0;while(a&&z!=full){int i=first(a);a&=a-1;z|=rot(b,i);}return z;}
bool match(const vector<Mask>& choices,int j,Mask covered,int need){if(pc(covered)>=need)return true;if(j==(int)choices.size()||pc(covered)+(int)choices.size()-j<need)return false;Mask m=choices[j]&~covered;while(m){Mask b=m&-m;m-=b;if(match(choices,j+1,covered|b,need))return true;}return match(choices,j+1,covered,need);}
bool dfs(int n){nodes++;if(nodes%10000000==0)cerr<<"nodes="<<nodes<<" dead="<<dead<<" checks="<<checks<<" n="<<n<<"\n";if(n==p-start)return true;Mask dom[64];int best=-1,bn=c+1;
 for(int i=start;i<p;i++){if(f[i]>=0){dom[i]=Mask(1)<<f[i];continue;}Mask a=full;for(int j=start;j<p&&a;j++)if(f[j]>=0){int u=(i+j)%p;if(u&&dups[u]==slack)a&=~rot(used[u],mod(-f[j],c));}dom[i]=a;int k=pc(a);if(!k){dead++;return false;}if(k<bn){best=i;bn=k;}}
 for(int u=1;u<p;u++){Mask missing=full^used[u];int need=pc(missing);if(!need)continue;vector<Mask> ch;Mask unionm=0;for(auto [i,j]:pairs[u])if(f[i]<0||f[j]<0){Mask z=sumset(dom[i],dom[j])&missing;if(z){ch.push_back(z);unionm|=z;}}if(unionm!=missing||(int)ch.size()<need){dead++;return false;}if(need<=5&&need>=2&&ch.size()<=7){sort(ch.begin(),ch.end(),[](Mask a,Mask b){return pc(a)<pc(b);});checks++;if(!match(ch,0,0,need)){dead++;return false;}}}
 for(Mask a=dom[best];a;a&=a-1){int v=first(a);put(best,v);if(dfs(n+1))return true;unput(best);}return false;
}
int main(int argc,char**argv){if(argc<3)return 2;p=atoi(argv[1]);c=atoi(argv[2]);start=argc>4?atoi(argv[4]):1;slack=(p-1)/2-start-c;if(slack<0||p%2==0||c%2==0||p>=64||c>=32)return 2;for(int i=0;i<p;i++)f[i]=-1;full=(Mask(1)<<c)-1;for(int i=start;i<p;i++)for(int j=i+1;j<p;j++)if((i+j)%p)pairs[(i+j)%p].push_back({i,j});if(start){put(1,0);put(2,argc>3?atoi(argv[3]):1);}else{put(0,0);put(1,argc>3?atoi(argv[3]):1);}bool yes=dfs(2);cout<<"p="<<p<<" c="<<c<<" found="<<yes<<" nodes="<<nodes<<" dead="<<dead<<" checks="<<checks<<" f=";if(yes)for(int i=start;i<p;i++)cout<<f[i]<<",";cout<<"\n";}
