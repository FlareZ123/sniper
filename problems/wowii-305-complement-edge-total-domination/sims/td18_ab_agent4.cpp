#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using ull=uint64_t;int pc(U x){return __builtin_popcount(x);}constexpr int C=8,ALL=255;int ix[C][C],N[C];
struct Group{array<int,4> v;array<uint8_t,8> deg;uint32_t pairs;int sz;};
long long allA=0,allAB=0,allFixed=0,checked=0;uint32_t pbits[256];
bool pairbad(int a,int b,const vector<int>& fixed){int z=a|b;for(int f:fixed)if((z|f)==ALL)return true;return false;}
void eval(U emask){int e=pc(emask);for(int i=0;i<C;i++)N[i]=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(emask>>ix[i][j]&1){N[i]|=1<<j;N[j]|=1<<i;}vector<int> fixed(N,N+C),valid;uint32_t missing=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if(!(N[i]>>j&1)&&!(N[i]&N[j]))missing|=1u<<ix[i][j];
 for(int m=1;m<=ALL;m++){if(pc(m)>3)continue;bool good=1;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if((m|N[i]|N[j])==ALL)good=0;if(good)valid.push_back(m);}
 vector<Group> groups; int V=valid.size(); vector<bitset<100>> can(V);for(int i=0;i<V;i++)for(int j=i+1;j<V;j++)if(!pairbad(valid[i],valid[j],fixed))can[i][j]=1;
 int minsz=28-2*e;
 for(int i=0;i<V;i++)for(int j=i+1;j<V;j++)if(can[i][j])for(int k=j+1;k<V;k++)if(can[i][k]&&can[j][k]){int a=valid[i],b=valid[j],c=valid[k];if((a|b|c)==ALL)continue;for(int l=k+1;l<V;l++)if(can[i][l]&&can[j][l]&&can[k][l]){int d=valid[l];if((a|b|c|d)!=ALL||pc(a)+pc(b)+pc(c)+pc(d)<minsz)continue;if((a|b|d)==ALL||(a|c|d)==ALL||(b|c|d)==ALL)continue;Group g{{a,b,c,d},{},pbits[a]|pbits[b]|pbits[c]|pbits[d],pc(a)+pc(b)+pc(c)+pc(d)};for(int m:g.v)for(int x=0;x<C;x++)g.deg[x]+=m>>x&1;groups.push_back(g);}}
 allA+=groups.size();long long AB=0,fx=0;
 vector<vector<int>> idxPair(28);for(int i=0;i<(int)groups.size();i++)for(int p=0;p<28;p++)if(groups[i].pairs>>p&1)idxPair[p].push_back(i);
 vector<int> allIdx(groups.size());iota(allIdx.begin(),allIdx.end(),0);
 // Compare all groups with enough aggregate degree and missing pair coverage. For every A, precompute compatibility of B masks and pairs against A.
 for(int i=0;i<(int)groups.size();i++){const auto &A=groups[i];int need[8];bool impossible=0;for(int x=0;x<C;x++){need[x]=max(1,5-pc(N[x])-A.deg[x]);if(need[x]>4)impossible=1;}if(impossible)continue;uint32_t mp=missing&~A.pairs;const vector<int>* cand=&allIdx;for(int p=0;p<28;p++)if(mp>>p&1)if(idxPair[p].size()<cand->size())cand=&idxPair[p];for(int j:*cand){if(j<i)continue;const auto &B=groups[j];if(A.sz+B.sz+2*e<40||(mp&~B.pairs))continue;bool good=1;for(int x=0;x<C;x++)if(B.deg[x]<need[x]){good=0;break;}if(!good)continue;for(int a:A.v)for(int b:B.v){int z=a|b;for(int f:fixed)if((z|f)==ALL)good=0;}if(!good)continue;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int c:B.v)if((A.v[a]|A.v[b]|c)==ALL)good=0;if(!good)continue;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int c:A.v)if((B.v[a]|B.v[b]|c)==ALL)good=0;if(!good)continue;AB++;
 // Check all fixed neighborhoods of roots and C, and known partial domination constraints.
 U nn[18]{};auto edge=[&](int a,int b){nn[a]|=1u<<b;nn[b]|=1u<<a;};edge(0,1);for(int z=0;z<4;z++){edge(0,2+z);edge(1,6+z);}for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)if(N[a]>>b&1)edge(10+a,10+b);
 for(int a=0;a<4;a++)for(int b=0;b<8;b++){if(A.v[a]>>b&1)edge(2+a,10+b);if(B.v[a]>>b&1)edge(6+a,10+b);}
 vector<int> F={0,1,10,11,12,13,14,15,16,17};
 for(int a=0;a<10&&good;a++)for(int b=a+1;b<10;b++)if(pc(nn[F[a]]|nn[F[b]])>10)good=0;if(!good)continue;
 for(int a=0;a<10&&good;a++)for(int b=a+1;b<10;b++)for(int c=b+1;c<10;c++)if(pc(nn[F[a]]|nn[F[b]]|nn[F[c]])>13)good=0;if(!good)continue;
 for(int a=0;a<10&&good;a++)for(int b=a+1;b<10&&good;b++)for(int c=b+1;c<10&&good;c++)for(int d=c+1;d<10&&good;d++){
  U R=(1u<<18)-1^(nn[F[a]]|nn[F[b]]|nn[F[c]]|nn[F[d]]);if(pc(R)<2){good=0;break;}if(pc(R)==2){int x=__builtin_ctz(R),y=__builtin_ctz(R&(R-1));if((nn[x]&nn[y])||((x<2||x>=10||y<2||y>=10)&&!(nn[x]>>y&1))){good=0;break;}}
  for(int x=0;x<18;x++)if((nn[x]&R)==R){good=0;break;}
 }
 if(!good)continue;
 // Every degree-five C vertex must have a degree-five adjacent partner with no common neighbor. For an A/B partner, check only already fixed obstructions.
 for(int x=10;x<18&&good;x++)if(pc(nn[x])==5){bool partner=false;for(int y=2;y<18;y++)if((nn[x]>>y&1)&&!(nn[x]&nn[y])&&(y<10||pc(nn[y])==5)){partner=true;break;}if(!partner)good=0;}
 if(!good)continue;fx++;printf("PAT %u %d %d %d %d %d %d %d %d\n",emask,A.v[0],A.v[1],A.v[2],A.v[3],B.v[0],B.v[1],B.v[2],B.v[3]);
 }}
 allAB+=AB;allFixed+=fx;checked++;fprintf(stderr,"C %u e %d groups %zu pairs %lld fixed %lld\n",emask,e,groups.size(),AB,fx);fflush(stdout);
}
int main(){int k=0;for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)ix[i][j]=ix[j][i]=k++;for(int m=0;m<256;m++)for(int i=0;i<C;i++)for(int j=i+1;j<C;j++)if((m>>i&1)&&(m>>j&1))pbits[m]|=1u<<ix[i][j];string s;while(getline(cin,s)){U m;sscanf(s.c_str(),"C %u",&m);eval(m);}fprintf(stderr,"checked %lld groups %lld AB %lld fixed %lld\n",checked,allA,allAB,allFixed);}
