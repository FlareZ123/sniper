// g++ -O3 -std=c++17 Pencil10Geometry31.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17, L=306;
struct Line{int a,b,c;}; vector<Line> lines;
int I[L][L];
int mod(int a){a%=p;return a<0?a+p:a;}
int inv(int a){for(int i=1;i<p;i++)if(mod(a*i)==1)return i;assert(false);return 0;}
int meet(Line A,Line B){int d=mod(A.a*B.b-A.b*B.a);if(!d)return -1;int e=inv(d);return p*mod((A.c*B.b-A.b*B.c)*e)+mod((A.a*B.c-A.c*B.a)*e);}
int param(int l,int q){return lines[l].b==0?q%p:q/p;}
int id(int a,int b,int c){for(int i=0;i<L;i++)if(lines[i].a==a&&lines[i].b==b&&lines[i].c==c)return i;assert(false);return 0;}
bool has(const vector<int>&s,int l){return find(s.begin(),s.end(),l)!=s.end();}
unsigned roots(int l,const vector<int>&s){unsigned m=0;for(int j:s)if(I[l][j]>=0)m|=1u<<param(l,I[l][j]);return m;}
int count(unsigned m){return __builtin_popcount(m);}
vector<unsigned> masks(unsigned m){vector<unsigned> out;for(unsigned x=0;x<(1u<<p);x++)if((x&m)==m&&count(x)==3)out.push_back(x);return out;}
vector<int> anc;set<vector<int>> seen;long long tri=0,assignments=0;
void triangle_check(vector<int>s){sort(s.begin(),s.end());if(!seen.insert(s).second)return;tri++;unsigned am=0;array<int,10> cs{};for(int i=0;i<10;i++){cs[i]=count(roots(s[i],s));if(has(anc,s[i]))am|=1u<<i;}
 for(unsigned h=1;h<1024;h++)if(!(h&am)&&count(h)<=2){assignments++;vector<int> bad,good;for(int i=0;i<10;i++)if((h>>i&1)||cs[i]<=3)bad.push_back(s[i]);else good.push_back(s[i]);bool ok=true;for(int l:good)if(count(roots(l,bad))<5){ok=false;break;}assert(!ok);}}
void tri_extend(vector<int>&s,const vector<int>&cand,int at){if(s.size()==10){triangle_check(s);return;}int n=10-s.size();for(int i=at;i+n<=(int)cand.size();i++){s.push_back(cand[i]);tri_extend(s,cand,i+1);s.pop_back();}}
vector<vector<int>> bases(int n){if(n==1)return {{0}};if(n==2)return {{0,1}};vector<vector<int>> v;for(int a=2;a<p;a++)v.push_back({0,1,a});return v;}
vector<int> bad,heavy,good;vector<unsigned> cross;int h,g;long long htest=0,extensions=0;
bool add(int l,vector<unsigned>&next){next=cross;for(int i=0;i<(int)bad.size();i++){if(I[l][bad[i]]>=0)next[i]|=1u<<param(bad[i],I[l][bad[i]]);if(count(next[i])>3)return false;}return true;}
void good_extend(const vector<int>&cand,int at){if((int)good.size()==g){extensions++;assert(false);return;}int n=g-good.size();for(int i=at;i+n<=(int)cand.size();i++){vector<unsigned> nx;if(!add(cand[i],nx))continue;auto old=cross;cross=nx;good.push_back(cand[i]);good_extend(cand,i+1);good.pop_back();cross=old;}}
void heavy_extend(const vector<int>&cand,int at){if((int)heavy.size()==h){htest++;vector<int> bh=bad;bh.insert(bh.end(),heavy.begin(),heavy.end());vector<int> eligible;for(int l:cand)if(!has(heavy,l)&&count(roots(l,bh))>=5){vector<unsigned> nx;if(add(l,nx))eligible.push_back(l);}if((int)eligible.size()>=g)good_extend(eligible,0);return;}int n=h-heavy.size();for(int i=at;i+n<=(int)cand.size();i++){vector<unsigned> nx;if(!add(cand[i],nx))continue;auto old=cross;cross=nx;heavy.push_back(cand[i]);heavy_extend(cand,i+1);heavy.pop_back();cross=old;}}
int main(){for(int b=0;b<p;b++)for(int c=0;c<p;c++)lines.push_back({1,b,c});for(int c=0;c<p;c++)lines.push_back({0,1,c});assert(lines.size()==L);for(int i=0;i<L;i++)for(int j=0;j<L;j++)I[i][j]=meet(lines[i],lines[j]);
 anc={id(0,1,0),id(1,0,0),id(1,16,16)}; // y=0, x=0, y=x+1
 vector<unsigned> ms[3];for(int i=0;i<3;i++){unsigned m=roots(anc[i],anc);ms[i].push_back(m);for(int j=0;j<p;j++)if(!(m>>j&1))ms[i].push_back(m|1u<<j);}
 int maxcand=0,nm=0;for(unsigned a:ms[0])for(unsigned b:ms[1])for(unsigned c:ms[2]){nm++;array<unsigned,3> m={a,b,c};vector<int> cand;for(int l=0;l<L;l++)if(!has(anc,l)){bool ok=true;for(int i=0;i<3;i++)if(I[l][anc[i]]>=0&&!(m[i]>>param(anc[i],I[l][anc[i]])&1)){ok=false;break;}if(ok)cand.push_back(l);}maxcand=max(maxcand,(int)cand.size());auto s=anc;tri_extend(s,cand,0);}
 assert(nm==4096&&maxcand==9&&tri==1170&&assignments==32760);cout<<"triangle "<<nm<<" "<<maxcand<<" "<<tri<<" "<<assignments<<" PASS\n";
 for(int a=1;a<=3;a++)for(int b=a;b<=3;b++)if(a+b>=3){for(auto A:bases(a))for(auto B:bases(b)){bad.clear();for(int x:A)bad.push_back(id(1,0,x));for(int y:B)bad.push_back(id(0,1,y));cross.clear();for(int l:bad)cross.push_back(roots(l,bad));for(unsigned ma:masks(cross[0]))for(unsigned mb:masks(cross[a])){vector<int> cand;for(int l=0;l<L;l++)if(!has(bad,l)){int q=I[l][bad[0]],r=I[l][bad[a]];if(q>=0&&!(ma>>param(bad[0],q)&1))continue;if(r>=0&&!(mb>>param(bad[a],r)&1))continue;vector<unsigned> nx;if(add(l,nx))cand.push_back(l);}for(h=1;h<=2;h++){g=10-a-b-h;if(g<0||g>5)continue;heavy_extend(cand,0);}}}cout<<"two classes "<<a<<","<<b<<" cumulative "<<htest<<" "<<extensions<<"\n";}
 assert(htest==929485&&extensions==0);cout<<"PASS\n";
}
