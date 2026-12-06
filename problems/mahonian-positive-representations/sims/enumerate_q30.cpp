#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <unordered_map>
#include <iostream>
#include <fstream>
#include <cstdint>
using namespace std;
using Vec=vector<int>;
const array<int,7> mah4={1,3,5,6,5,3,1};
const array<int,11> mah5={1,4,9,15,20,22,20,15,9,4,1};
const array<int,16> mah6={1,5,14,29,49,71,90,101,101,90,71,49,29,14,5,1};
struct Row { array<int,6> p3{}; int base=0; array<int,18> coeff{}; };
int p3(int a,int b,int c){int x=(a>b)+(a>c), y=(b>a)+(b>c);return 2*x+(y>(x==0?1:0));}
// lexical order of perms of three
int cell(int a,int b,int c,int d){int g=a> d;int l=min(a,d),h=max(a,d);int i=(b>l)+(b>h),j=(c>l)+(c>h);return 9*g+3*i+j;}
vector<Row> rows(int n){Vec p(n);iota(p.begin(),p.end(),0);vector<Row> rr;do{Row r;for(int i=0;i<n-2;i++)r.p3[p3(p[i],p[i+1],p[i+2])]++;
 // sum F3 - internal descents: every adjacent edge internal counted twice except endpoints
 for(int i=1;i<n-2;i++)r.base-=p[i]>p[i+1];
 for(int i=0;i<n;i++)for(int j=i+3;j<n;j++)r.coeff[cell(p[i],p[i+1],p[j-1],p[j])]++;
 rr.push_back(r);}while(next_permutation(p.begin(),p.end()));return rr;}
int base(const Row&r,const array<int,6>&z){return r.base+inner_product(r.p3.begin(),r.p3.end(),z.begin(),0);}
using Table=array<int,9>;
struct Candidate{Table t;uint32_t hist;};
uint32_t encode(const array<int,7>&h){uint32_t x=0;for(int i=0;i<7;i++)x|=(h[i]<<(3*i));return x;}
vector<Candidate> gen(const array<vector<int>,9>&bs){array<int,9> lo{},hi{};for(int i=0;i<9;i++){lo[i]=-(*min_element(bs[i].begin(),bs[i].end()));hi[i]=6-(*max_element(bs[i].begin(),bs[i].end()));if(lo[i]>hi[i])return {};}
 vector<Candidate> out;
 // t(i,j) = a[i] + b[j], a[0]=0; first two row offsets enumerate feasible interval intersections
 int a1lo=-100,a1hi=100,a2lo=-100,a2hi=100;for(int j=0;j<3;j++){a1lo=max(a1lo,lo[3+j]-hi[j]);a1hi=min(a1hi,hi[3+j]-lo[j]);a2lo=max(a2lo,lo[6+j]-hi[j]);a2hi=min(a2hi,hi[6+j]-lo[j]);}
 for(int a1=a1lo;a1<=a1hi;a1++)for(int a2=a2lo;a2<=a2hi;a2++){array<int,3>L{},H{};for(int j=0;j<3;j++){L[j]=max({lo[j],lo[3+j]-a1,lo[6+j]-a2});H[j]=min({hi[j],hi[3+j]-a1,hi[6+j]-a2});}
 for(int b0=L[0];b0<=H[0];b0++)for(int b1=L[1];b1<=H[1];b1++)for(int b2=L[2];b2<=H[2];b2++){Table t={b0,b1,b2,b0+a1,b1+a1,b2+a1,b0+a2,b1+a2,b2+a2};array<int,7>h{};bool ok=true;for(int i=0;i<9&&ok;i++)for(int b:bs[i])if(++h[b+t[i]]>mah4[b+t[i]]){ok=false;break;}if(ok)out.push_back({t,encode(h)});}
 }
 return out;
}
template<size_t K>bool check(const vector<Row>&rs,const vector<int>&bases,const array<int,K>&ma,const Table&a,const Table&b){array<int,K>h{};for(size_t i=0;i<rs.size();i++){const auto&r=rs[i];int v=bases[i];for(int j=0;j<9;j++)v+=r.coeff[j]*a[j]+r.coeff[j+9]*b[j];if(v<0||v>=int(K)||++h[v]>ma[v])return false;}return h==ma;}
int main(int argc,char**argv){if(argc!=2){cerr<<"usage: enumerate_q30 candidates.txt\n";return 1;}auto r4=rows(4),r5=rows(5),r6=rows(6);array<int,6>z={0,1,1,2,2,3};uint64_t c4=0,c5=0,c6=0;int iz=0;ofstream out(argv[1]);if(!out)return 1;do{iz++;array<array<vector<int>,9>,2>bs;for(auto&r:r4){int k=find(r.coeff.begin(),r.coeff.end(),1)-r.coeff.begin();bs[k/9][k%9].push_back(base(r,z));}auto a=gen(bs[0]),b=gen(bs[1]);unordered_multimap<uint32_t,int> mb;for(int j=0;j<(int)b.size();j++)mb.emplace(b[j].hist,j);vector<int>b5,b6;for(auto&r:r5)b5.push_back(base(r,z));for(auto&r:r6)b6.push_back(base(r,z));uint64_t l4=0,l5=0,l6=0;for(auto&aa:a){auto p=mb.equal_range(encode(mah4)-aa.hist);for(auto it=p.first;it!=p.second;it++){auto&bb=b[it->second];l4++;if(!check(r5,b5,mah5,aa.t,bb.t))continue;l5++;if(!check(r6,b6,mah6,aa.t,bb.t))continue;l6++;for(int q:z)out<<q<<' ';for(int q:aa.t)out<<q<<' ';for(int q:bb.t)out<<q<<' ';out<<'\n';}}
 c4+=l4;c5+=l5;c6+=l6;cerr<<iz<<" group "<<a.size()<<' '<<b.size()<<" pass "<<l4<<' '<<l5<<' '<<l6<<" total "<<c4<<' '<<c5<<' '<<c6<<'\n';
 }while(next_permutation(z.begin(),z.end()));cerr<<"DONE "<<iz<<' '<<c4<<' '<<c5<<' '<<c6<<'\n';}
