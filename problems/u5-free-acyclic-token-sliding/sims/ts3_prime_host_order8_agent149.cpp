// Exhaust all prime U5-free order-eight tournaments via Schmerl-Trotter extensions.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
bool arc(const vector<uint32_t>&o,int u,int v){return(o[u]>>v)&1U;}
bool tri(const vector<uint32_t>&o,int a,int b,int c){return!((arc(o,a,b)&&arc(o,b,c)&&arc(o,c,a))||(arc(o,a,c)&&arc(o,c,b)&&arc(o,b,a)));}
int pos(int u,int v){if(u>v)swap(u,v);int k=0;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++,k++)if(a==u&&b==v)return k;return -1;}
uint16_t base_u5(){uint16_t m=0;int k=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,k++){bool e=((j-i)%5==1||(j-i)%5==2);if(i==0&&j==1)e=false;if(e)m|=uint16_t(1U<<k);}return m;}
unordered_set<uint16_t> orbit_u5(){unordered_set<uint16_t>r;array<int,5>p={0,1,2,3,4};uint16_t b=base_u5();do{uint16_t m=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){bool e=(b>>pos(i,j))&1U;int x=p[i],y=p[j];if((x<y)?e:!e)m|=uint16_t(1U<<pos(x,y));}r.insert(m);}while(next_permutation(p.begin(),p.end()));return r;}
uint16_t mask5(const vector<uint32_t>&o,const array<int,5>&s){uint16_t m=0;int k=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,k++)if(arc(o,s[i],s[j]))m|=uint16_t(1U<<k);return m;}
bool u5free(const vector<uint32_t>&o,const unordered_set<uint16_t>&u){int n=o.size();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++)if(u.count(mask5(o,{a,b,c,d,e})))return false;return true;}
bool prime(const vector<uint32_t>&o){int n=o.size();for(int m=0;m<(1<<n);m++){int sz=__builtin_popcount((unsigned)m);if(sz<2||sz==n)continue;bool h=true;for(int x=0;x<n&&h;x++)if(!(m>>x&1)){int v=-1;for(int y=0;y<n;y++)if(m>>y&1){int z=arc(o,x,y);if(v<0)v=z;else if(v!=z){h=false;break;}}}if(h)return false;}return true;}
bool strongT(const vector<uint32_t>&o){int n=o.size();for(int rev=0;rev<2;rev++){vector<char>s(n);vector<int>q={0};s[0]=1;for(size_t h=0;h<q.size();h++)for(int v=0;v<n;v++)if(v!=q[h]&&!s[v]&&(rev?arc(o,v,q[h]):arc(o,q[h],v)))s[v]=1,q.push_back(v);if((int)q.size()!=n)return false;}return true;}
bool strongTS3(const vector<uint32_t>&o){int n=o.size();vector<int>st,id(1<<n,-1);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)if(tri(o,a,b,c)){int m=(1<<a)|(1<<b)|(1<<c);id[m]=st.size();st.push_back(m);}if(st.empty())return false;vector<vector<int>>g(st.size()),rg(st.size());for(int i=0;i<(int)st.size();i++){int m=st[i];for(int u=0;u<n;u++)if(m>>u&1)for(int v=0;v<n;v++)if(!(m>>v&1)&&arc(o,u,v)){int z=(m^(1<<u))|(1<<v);if(id[z]>=0){int j=id[z];g[i].push_back(j);rg[j].push_back(i);}}}auto all=[&](const vector<vector<int>>&G){vector<char>s(st.size());vector<int>q={0};s[0]=1;for(size_t h=0;h<q.size();h++)for(int v:G[q[h]])if(!s[v])s[v]=1,q.push_back(v);return q.size()==st.size();};return all(g)&&all(rg);}
vector<uint32_t> build7(uint32_t m){vector<uint32_t>o(7);int k=0;for(int i=0;i<7;i++)for(int j=i+1;j<7;j++,k++)if(m>>k&1U)o[i]|=1U<<j;else o[j]|=1U<<i;return o;}
vector<uint32_t> extend8(const vector<uint32_t>&a,int bits){vector<uint32_t>o(8);for(int i=0;i<7;i++)o[i]=a[i];for(int i=0;i<7;i++)if(bits>>i&1)o[i]|=1U<<7;else o[7]|=1U<<i;return o;}
int main(){auto u=orbit_u5();uint64_t bases=0,candidates=0,eligible=0,fail=0;for(uint32_t m=0;m<(1U<<21);m++){auto a=build7(m);if(!prime(a)||!u5free(a,u))continue;bases++;for(int b=0;b<128;b++){candidates++;auto o=extend8(a,b);if(!u5free(o,u)||!prime(o)||!strongT(o))continue;eligible++;if(!strongTS3(o)){fail++;cerr<<"TS3 failure in order-eight prime U5-free extension\n";}}}cout<<"prime U5-free order-seven bases="<<bases<<" extensions tested="<<candidates<<" prime strong U5-free order-eight candidates="<<eligible<<" TS3 failures="<<fail<<"\n";return fail?1:0;}
