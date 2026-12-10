#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,P>;
struct Mat{int ns,nt;vector<int> src,dst;uint8_t a[P][P]{};};
Mat interp(vector<int> src,vector<int> dst){Mat m; m.ns=src.size();m.nt=dst.size();m.src=src;m.dst=dst;for(int u:dst)for(int j=0;j<m.ns;j++){int z=1;for(int h=0;h<m.ns;h++)if(h!=j)z=mod(z*(u-src[h])*inv(src[j]-src[h]));m.a[u][j]=z;}return m;}
int main(int argc,char**argv){int K=argc>1?atoi(argv[1]):3;unsigned bad=argc>2?atoi(argv[2]):3;int L=P-__builtin_popcount(bad);assert(L>=13);int D[5]={0,1,4,13,16};vector<int> allowed[P];int s3[P][P];for(auto &r:s3)fill(begin(r),end(r),-1);bool valid[P][P][P]{};for(int i=0;i<5;i++)for(int j=i;j<(K>=2?5:i+1);j++)for(int k=j;k<(K>=3?5:j+1);k++){int x=D[i],y=K>=2?D[j]:0,z=K>=3?D[k]:0;int a=mod(x+y+z),b=mod(x*x+y*y+z*z),c=mod(x*x*x+y*y*y+z*z*z);assert(s3[a][b]<0||s3[a][b]==c);if(s3[a][b]<0)allowed[a].push_back(b);s3[a][b]=c;valid[a][b][c]=true;}
 vector<int> light,heavy;for(int t=0;t<P;t++)(bad>>t&1?heavy:light).push_back(t);vector<int> src3(light.begin(),light.begin()+13),dst3;for(int t=0;t<P;t++)if(find(src3.begin(),src3.end(),t)==src3.end())dst3.push_back(t);Mat M3=interp(src3,dst3);map<unsigned,Mat> cache;
 uint64_t q1=0,anchor=0,q2=0,q3=0,ext=0,fail=0;set<array<int,3>> heavykeys,invalidkeys;uint64_t invalidProfiles=0;int c[P],S1[P],S2[P],S3[P];
 for(int code=0;code<1419857;code++){int rem=code;for(int i=0;i<5;i++)c[i]=rem%P,rem/=P;bool ok=true;for(int t=0;t<P;t++){int y=c[4];for(int j=3;j>=0;j--)y=(y*t+c[j])%P;S1[t]=y;if(!(bad>>t&1)&&allowed[y].empty()){ok=false;break;}}if(!ok)continue;q1++;
 // Select the nine light anchors with smallest number of admissible second moments.
 auto order=light;stable_sort(order.begin(),order.end(),[&](int a,int b){return allowed[S1[a]].size()<allowed[S1[b]].size();});order.resize(9);sort(order.begin(),order.end());unsigned mask=0;for(int t:order)mask|=1u<<t;auto it=cache.find(mask);if(it==cache.end()){vector<int> dst;for(int t:light)if(!(mask>>t&1))dst.push_back(t);sort(dst.begin(),dst.end(),[&](int a,int b){return a<b;});dst.insert(dst.end(),heavy.begin(),heavy.end());it=cache.emplace(mask,interp(order,dst)).first;}auto &M=it->second;
 int vals[9];auto dfs=[&](auto&&self,int d)->void{if(d<9){for(int v:allowed[S1[order[d]]]){vals[d]=v;S2[order[d]]=v;self(self,d+1);}return;}anchor++;for(int t:M.dst){int s=0;for(int j=0;j<9;j++)s+=M.a[t][j]*vals[j];S2[t]=s%P;if(!(bad>>t&1)&&s3[S1[t]][S2[t]]<0)return;}q2++;
 for(int t:light)S3[t]=s3[S1[t]][S2[t]];for(int t:dst3){int s=0;for(int j=0;j<13;j++)s+=M3.a[t][j]*S3[src3[j]];if(!(bad>>t&1)){if(s%P!=S3[t])return;}else S3[t]=s%P;}q3++;bool ex=true;for(int t:heavy){array<int,3> key{S1[t],S2[t],S3[t]};heavykeys.insert(key);if(!valid[key[0]][key[1]][key[2]]){invalidkeys.insert(key);ex=false;}}if(ex)ext++;else {invalidProfiles++;if(invalidProfiles<=4){cout<<"EX bad="<<bad<<" c=";for(int j=0;j<5;j++)cout<<c[j]<<",";cout<<" heavy=";for(int t:heavy)cout<<"("<<S1[t]<<","<<S2[t]<<","<<S3[t]<<")";cout<<"\n";}}};dfs(dfs,0);
 }
 cout<<"K="<<K<<" bad="<<bad<<" L="<<L<<" S1="<<q1<<" anchors="<<anchor<<" S2="<<q2<<" S3="<<q3<<" ext="<<ext<<" invalidProfiles="<<invalidProfiles<<" heavykeys="<<heavykeys.size()<<" invalidkeys="<<invalidkeys.size()<<"\n";for(auto a:invalidkeys)cout<<"invalid "<<a[0]<<","<<a[1]<<","<<a[2]<<"\n";
}
