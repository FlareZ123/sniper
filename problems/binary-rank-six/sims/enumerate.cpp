#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int R=6, V=64, P=101;
struct Col{U allow, ones;};
vector<array<int,6>> perms;
vector<array<array<U,256>,8>> ptables;
array<U,6> coord;
int inv[P];
int rk(U mask){int b[6][6]={};int r=0;mask&=~1ULL;while(mask){int x=countr_zero(mask);mask&=mask-1;int a[6];for(int j=0;j<6;j++)a[j]=(x>>j)&1;for(int j=0;j<6;j++){if(a[j]==0)continue;if(b[j][j]){int k=a[j];for(int l=j;l<6;l++)a[l]=(a[l]+P-k*b[j][l]%P)%P;}else{int k=inv[a[j]];for(int l=j;l<6;l++)b[j][l]=a[l]*k%P;r++;break;}}if(r==6)return r;}return r;}
void prep(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;array<int,6> p={0,1,2,3,4,5};do{perms.push_back(p);array<array<U,256>,8> t{};for(int i=0;i<8;i++){U one[8]={};for(int j=0;j<8;j++){int x=8*i+j,y=0;for(int k=0;k<6;k++)if((x>>k)&1)y|=1<<p[k];one[j]=1ULL<<y;}for(int k=1;k<256;k++)t[i][k]=t[i][k&(k-1)]|one[countr_zero((unsigned)k)];}ptables.push_back(t);}while(next_permutation(p.begin(),p.end()));for(int j=0;j<6;j++)for(int x=0;x<64;x++)if(x>>j&1)coord[j]|=1ULL<<x;}
U permute(U x,int i){const auto &t=ptables[i];return t[0][x&255]|t[1][x>>8&255]|t[2][x>>16&255]|t[3][x>>24&255]|t[4][x>>32&255]|t[5][x>>40&255]|t[6][x>>48&255]|t[7][x>>56&255];}
// All permutations taking the source coordinate degree vector into sorted order.
// Cache by relative order (base-6 labels, equal counts have same label).
unordered_map<int,vector<int>> permcache;
U canon(U x){array<int,6> w,s;for(int j=0;j<6;j++)w[j]=popcount(x&coord[j]);s=w;sort(s.begin(),s.end());int key=0;for(int j=0;j<6;j++)key=key*6+(int)(lower_bound(s.begin(),s.end(),w[j])-s.begin());auto it=permcache.find(key);if(it==permcache.end()){vector<int> a;for(int i=0;i<720;i++){bool ok=true;for(int j=0;j<6;j++)if(w[j]!=s[perms[i][j]]){ok=false;break;}if(ok)a.push_back(i);}it=permcache.emplace(key,move(a)).first;}U best=~0ULL;for(int p:it->second)best=min(best,permute(x,p));return best;}
vector<Col> cols;
unordered_map<U,unordered_set<U>> colmap;
array<int,6> aa;
int threshold, maxnum=14;
long long tested=0, canonCols=0;
void gen(int i,int lower){if(i<6){for(int a=lower;a<=maxnum;a++){aa[i]=a;gen(i+1,a);}return;}tested++;int gcdnum=0;for(int a:aa)gcdnum=gcd(gcdnum,abs(a));if(!gcdnum)return;int sums[64]={};U masks[169]={};masks[84]=1;for(int x=1;x<64;x++){sums[x]=sums[x&(x-1)]+aa[countr_zero((unsigned)x)];masks[sums[x]+84]|=1ULL<<x;}U zero=masks[84];for(int d=1;d<=maxnum;d++){if(gcd(d,gcdnum)!=1)continue;U one=masks[84+d], s=zero|one;if(!one||popcount(s)<threshold+1||rk(s)<6)continue;canonCols++;for(int p=0;p<720;p++){U a=permute(s,p),b=permute(one,p);colmap[a].insert(b);}}}

vector<pair<U,int>> masks;
// Exact flat hash set; zero is impossible because all closure masks contain bit 0.
struct Seen {
 vector<U> keys=vector<U>(1<<20);size_t n=0;
 static U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 bool put(U x){size_t m=keys.size()-1,i=mix(x)&m;while(keys[i]&&keys[i]!=x)i=(i+1)&m;if(keys[i]==x)return false;keys[i]=x;++n;return true;}
 bool insert(U x){if((n+1)*5>keys.size()*4){auto old=move(keys);keys.assign(old.size()*2,0);n=0;for(U y:old)if(y)put(y);}return put(x);}
 size_t size()const{return n;}
};
Seen seen;
array<long long,65> counts{},goodcounts{},atomcounts{};
long long good=0,steps=0;int maxmin=0,maxatom=0, bound=12;
int rowatoms(U x){int a=0;for(int u=1;u<64;u++)if(x>>u&1){bool split=false;for(int v=(u-1)&u;v;v=(v-1)&u){if((x>>v&1)&&(x>>(u^v)&1)){split=true;break;}}if(!split)a++;}return a;}
int colatoms(U x,const vector<int>& ids){vector<U> v;for(int j:ids)for(U y:colmap[masks[j].first])v.push_back(x&y);unordered_set<U> have(v.begin(),v.end()), split;assert(have.size()==v.size());for(size_t i=0;i<v.size();i++)for(size_t j=0;j<i;j++)if(!(v[i]&v[j])&&have.contains(v[i]|v[j]))split.insert(v[i]|v[j]);return int(v.size()-split.size());}
void dfs(U x,const vector<int>& ids,int m){int n=popcount(x)-1;assert(n<=m);counts[n]++;steps++;if(n>=threshold&&rk(x)==6){good++;goodcounts[n]++;if(min(n,m)>maxmin){maxmin=min(n,m);cerr<<"maxmin "<<maxmin<<" n "<<n<<" m "<<m<<" mask "<<hex<<x<<dec<<" state "<<steps<<"\n";}int a=rowatoms(x);if(a>bound){int b=colatoms(x,ids);int z=min(a,b);atomcounts[z]++;if(z>maxatom){maxatom=z;cerr<<"maxatom "<<maxatom<<" n "<<n<<" m "<<m<<" atoms "<<a<<","<<b<<" mask "<<hex<<x<<dec<<"\n";}if(z>bound)cout<<hex<<x<<dec<<" "<<n<<" "<<m<<" "<<a<<" "<<b<<"\n";}}
 if(steps%10000==0)cerr<<"steps "<<steps<<" good "<<good<<" seen "<<seen.size()<<"\n";
 // Every possible next row with at least threshold compatible columns.
 // Compute support frequencies by iterating bits of each mask.
 int freq[64]={};for(int j:ids){auto [s,c]=masks[j];s&=~x;while(s){int u=countr_zero(s);s&=s-1;freq[u]+=c;}}
 U possible=x;for(int i=1;i<64;i++)if(freq[i]>=max(threshold,n+1))possible|=1ULL<<i;
 if(popcount(possible)<=threshold||rk(possible)<6)return;

 unordered_set<U> local;
 for(int i=1;i<64;i++)if(freq[i]>=max(threshold,n+1)){U child=~0ULL;vector<int> sub;for(int j:ids)if(masks[j].first>>i&1){sub.push_back(j);child&=masks[j].first;}assert((child&x)==x&&child!=x);if(popcount(child)-1>freq[i])continue;if(!local.insert(child).second)continue;U ca=canon(child);if(!seen.insert(ca))continue;dfs(child,sub,freq[i]);if(n==0)cerr<<"root child "<<i<<" complete at "<<steps<<"\n";}
}
int main(int argc,char**argv){threshold=argc>1?atoi(argv[1]):13;if(argc>2)maxnum=atoi(argv[2]);if(argc>3)bound=atoi(argv[3]);assert(maxnum<=14&&maxnum>0);prep();gen(0,-maxnum);for(auto &[a,bs]:colmap){masks.emplace_back(a,bs.size());for(U b:bs)cols.push_back({a,b});}sort(masks.begin(),masks.end());cerr<<"threshold "<<threshold<<" maxnum "<<maxnum<<" tested "<<tested<<" canonical cols "<<canonCols<<" masks "<<masks.size()<<" cols "<<cols.size()<<"\n";vector<int> ids(masks.size());iota(ids.begin(),ids.end(),0);U root=~0ULL;for(auto [s,c]:masks)root&=s;seen.insert(canon(root));dfs(root,ids,cols.size());cerr<<"DONE states "<<steps<<" good "<<good<<" maxmin "<<maxmin<<" maxatom "<<maxatom<<"\n";for(int i=0;i<=63;i++)if(counts[i]||atomcounts[i])cerr<<i<<" "<<counts[i]<<" "<<goodcounts[i]<<" "<<atomcounts[i]<<"\n";}
