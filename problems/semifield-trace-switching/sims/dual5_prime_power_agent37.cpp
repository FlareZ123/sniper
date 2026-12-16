// Exact degree-five projective reciprocal-plane census over prime powers q<=17.
#include "dual5_base_agent37.hpp"
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std; using u64=uint64_t; using Vec=array<int,5>;using Base=Dual5Base;
struct Field{
 int q,Q; Base B; array<int,6> f; vector<Vec> digits; vector<int> lead,norm,inv;vector<vector<int>> sc;
 int enc(const Vec&v){int x=0;for(int i=4;i>=0;--i)x=x*q+v[i];return x;}
 int add(int a,int b){int x=0;for(int i=4;i>=0;--i)x=x*q+B.a[digits[a][i]][digits[b][i]];return x;}
 int sub(int a,int b){int x=0;for(int i=4;i>=0;--i)x=x*q+B.s[digits[a][i]][digits[b][i]];return x;}
 int mul(int a,int b){int p[9]={};for(int i=0;i<5;i++)for(int j=0;j<5;j++)p[i+j]=B.a[p[i+j]][B.m[digits[a][i]][digits[b][j]]];for(int i=8;i>=5;i--){int c=p[i];if(c)for(int j=0;j<5;j++)p[i-5+j]=B.s[p[i-5+j]][B.m[c][f[j]]];}Vec v{};for(int i=0;i<5;i++)v[i]=p[i];return enc(v);}
 int powr(int a,int k){int r=1;while(k){if(k&1)r=mul(r,a);a=mul(a,a);k>>=1;}return r;}
 bool divisible(const vector<int>&g){int p[6];copy(f.begin(),f.end(),p);int d=g.size()-1;for(int j=5;j>=d;j--){int c=p[j];for(int i=0;i<d;i++)p[j-d+i]=B.s[p[j-d+i]][B.m[c][g[i]]];}for(int j=0;j<d;j++)if(p[j])return false;return true;}
 Field(int q_):q(q_),B(q_){Q=1;for(int i=0;i<5;i++)Q*=q;digits.resize(Q);lead.resize(Q,5);norm.resize(Q);inv.resize(Q);sc.assign(q,vector<int>(Q));for(int a=0;a<Q;a++){int x=a;for(int i=0;i<5;i++){digits[a][i]=x%q;x/=q;if(digits[a][i]&&lead[a]==5)lead[a]=i;}}
 for(int a=0;a<Q;a++)for(int k=0;k<q;k++){Vec v{};for(int j=0;j<5;j++)v[j]=B.m[k][digits[a][j]];sc[k][a]=enc(v);}
 for(int a=1;a<Q;a++)norm[a]=sc[B.iv[digits[a][lead[a]]]][a];
 bool found=false;for(int a=1;a<Q&&!found;a++){if(a%q==0)continue;for(int j=0;j<5;j++)f[j]=digits[a][j];f[5]=1;bool ok=true;for(int b=0;b<q&&ok;b++)if(divisible({b,1}))ok=false;for(int b=0;b<q&&ok;b++)for(int c=0;c<q&&ok;c++)if(divisible({b,c,1}))ok=false;if(ok)found=true;}assert(found);cerr<<"q="<<q<<" f=";for(int x:f)cerr<<x<<",";cerr<<"\n";for(int a=1;a<Q;a++)if(norm[a]==a){inv[a]=norm[powr(a,Q-2)];int prod=mul(a,inv[a]);assert(prod>0&&prod<q);}}
 int eliminate(int a,int b){int c=digits[a][lead[b]];return c?sub(a,sc[c][b]):a;}
 u64 triple(int a,int b,int c){c=eliminate(c,a);if(!c)return 0;c=eliminate(c,b);if(!c)return 0;c=norm[c];a=eliminate(a,c);b=eliminate(b,c);if(lead[c]<lead[a])swap(a,c);if(lead[c]<lead[b])swap(b,c);if(lead[b]<lead[a])swap(a,b);return (u64(a)*Q+b)*Q+c;}
 pair<int,int> pairbasis(int a,int b){if(lead[a]>lead[b])swap(a,b);b=norm[eliminate(b,a)];assert(b);a=eliminate(a,b);return {a,b};}
 vector<int> plane(int a,int b,int c){vector<int> out;for(int s=0;s<q;s++)for(int t=0;t<q;t++)out.push_back(norm[add(a,add(sc[s][b],sc[t][c]))]);for(int t=0;t<q;t++)out.push_back(norm[add(b,sc[t][c])]);out.push_back(norm[c]);sort(out.begin(),out.end());assert(unique(out.begin(),out.end())==out.end());return out;}
};
int main(int argc,char**argv){if(argc!=2&&argc!=4)return 2;int q=atoi(argv[1]);if(q<3||q>17)return 2;int start=argc==4?atoi(argv[2]):1,end=argc==4?atoi(argv[3]):q*q+1;if(start<1||start>end||end>q*q+1)return 2;
 Field F(q);int Q=F.Q,m=q*q+q+1,N=(Q-1)/(q-1);vector<char> seen(Q);map<int,u64> hist,perorbit;u64 total=0;int orbit=0,common=q*(q+1)*(q-1)*(q-2)/24;
 for(int z=q;z<Q;z++)if(!seen[z]){int cnt=0;for(int j=0;j<=q;j++){int c=j<q?1:0,d=j<q?j:1;int den=F.add(c,F.sc[d][z]);int di=F.powr(den,Q-2);for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(F.B.s[F.B.m[a][d]][F.B.m[b][c]]){int w=F.mul(F.add(a,F.sc[b][z]),di);assert(!seen[w]);seen[w]=1;cnt++;}}assert(cnt==q*(q*q-1));orbit++;if(orbit<start||orbit>end)continue;
 vector<int> U=F.plane(1,F.norm[z],F.norm[F.mul(z,z)]),I;for(int x:U)I.push_back(F.inv[x]);unordered_map<u64,uint8_t> d;d.reserve(size_t(m)*(m-1)*(m-2)/6);
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){auto [a,b]=F.pairbasis(I[i],I[j]);for(int k=j+1;k<m;k++){u64 key=F.triple(a,b,I[k]);if(key)++d[key];}}
 int num=0,prog=0;for(auto [k,c]:d){assert(c<=20);if(c>=16){assert(c==16||c==19||c==20);hist[c]++;num++;if(c==16)prog++;}}assert(prog==common);perorbit[num]++;total+=num;if(orbit%10==0)cerr<<"q="<<q<<" orbit="<<orbit<<" total="<<total<<"\n";
 }assert(orbit==q*q+1);cout<<"q="<<q<<" range="<<start<<".."<<end<<" orbits="<<orbit<<" supports="<<total*N<<" words="<<total*(Q-1)<<" normalized="<<total<<" triples_hist=";for(auto [c,n]:hist)cout<<c<<":"<<n<<",";cout<<" perorbit=";for(auto [c,n]:perorbit)cout<<c<<":"<<n<<",";cout<<endl;
}
