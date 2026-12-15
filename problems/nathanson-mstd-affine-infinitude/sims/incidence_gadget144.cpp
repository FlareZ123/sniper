#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <numeric>
#include <functional>
using namespace std;
constexpr int M=28,H=12,P=10007;
using R=array<int,M>;
struct Mat { vector<R> rows,coef; vector<int> piv; };
int m,h; vector<R> allrows; int invs[P]; uint64_t supports=0,supportbad=0,signeds=0,rankbad=0,collapsebad=0,relbad=0,passes=0,feas=0;bool stopfirst=false;
int norm(int a){a%=P;return a<0?a+P:a;}
void reduce(R &x,const Mat&A,R*co=nullptr){for(size_t i=0;i<A.rows.size();i++){int c=x[A.piv[i]];if(!c)continue;for(int j=0;j<m;j++)x[j]=norm(x[j]-c*A.rows[i][j]);if(co)for(int j=0;j<h;j++)(*co)[j]=norm((*co)[j]+c*A.coef[i][j]);}}
bool extend(Mat &A,R row,int k){for(int j=0;j<m;j++)row[j]=norm(row[j]);R removed{};reduce(row,A,&removed);int q=0;while(q<m&&!row[q])q++;if(q==m)return false;int f=invs[row[q]];for(int j=0;j<m;j++)row[j]=norm(f*row[j]);R coeff{};for(int j=0;j<h;j++)coeff[j]=norm(f*((j==k)-removed[j]));A.rows.push_back(row);A.coef.push_back(coeff);A.piv.push_back(q);return true;}
bool collapse(const Mat&A){vector<R> cols;for(int i=0;i<m;i++){R x{};x[i]=1;reduce(x,A);if(all_of(x.begin(),x.begin()+m,[](int a){return a==0;}))return true;for(const R&y:cols){bool plus=1,minus=1;for(int j=0;j<m;j++){plus&=(x[j]==y[j]);minus&=((x[j]+y[j])%P==0);}if(plus||minus)return true;}cols.push_back(x);}return false;}
struct Rel{R c;uint32_t pos,neg;};
void inspect(const vector<R>&B){signeds++;Mat A;for(int i=0;i<h;i++)if(!extend(A,B[i],i)){rankbad++;return;}if(collapse(A)){collapsebad++;return;}
 vector<Rel> rs;int counts[M]={};for(const R&r:allrows){R rr=r,c{};for(int j=0;j<m;j++)rr[j]=norm(rr[j]);reduce(rr,A,&c);if(any_of(rr.begin(),rr.begin()+m,[](int a){return a!=0;}))continue;Rel z{c,0,0};for(int j=0;j<m;j++)if(r[j]){counts[j]++;if(r[j]>0)z.pos|=1u<<j;else z.neg|=1u<<j;}rs.push_back(z);}
 if(*min_element(counts,counts+m)<2){relbad++;return;}passes++;
 uint32_t full=(1u<<m)-1;
 // global orientation reversal interchanges positive/negative, so first basis sign +1.
 for(uint32_t s=0;s<(1u<<(h-1));s++){
  uint32_t pos=0,neg=0;for(auto&r:rs){int v=r.c[0];for(int j=1;j<h;j++)v+=(s>>(j-1)&1)?r.c[j]:-r.c[j];v=norm(v);if(v==1)pos|=r.pos,neg|=r.neg;else if(v==P-1)pos|=r.neg,neg|=r.pos;if(pos==full&&neg==full)break;}
  if(pos==full&&neg==full){feas++;cout<<"FEASIBLE B ";for(auto&r:B){for(int j=0;j<m;j++)cout<<r[j]<<",";cout<<";";}cout<<" SIGNS 1,";for(int j=1;j<h;j++)cout<<((s>>(j-1)&1)?1:-1)<<",";cout<<"\n";cout.flush();if(stopfirst)exit(0);break;}
 }
}
struct DSU{int a[H+M];DSU(){iota(a,a+H+M,0);}int root(int x){return a[x]==x?x:a[x]=root(a[x]);}bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;a[x]=y;return true;}};
vector<int> rowlen,privateflag,cols; // column support masks
void signed_support(){supports++;assert((int)cols.size()==m);
 unsigned need=0,covered=0;for(int i=0;i<h;i++)if(privateflag[i])need|=1u<<i;
 for(unsigned J=1;J<(1u<<h)&&covered!=need;J++)if(__builtin_popcount(J)>=2){
   int boundary=0,own[H]={};for(int c:cols){unsigned x=J&c;if(x&&!(x&(x-1))){boundary++;own[__builtin_ctz(x)]++;if(boundary>3)break;}}
   if(boundary<=3)for(int i=0;i<h;i++)if((J>>i&1)&&privateflag[i]&&own[i]==1)covered|=1u<<i;
 }
 if(covered!=need){supportbad++;return;}vector<R>B(h);vector<vector<int>> inc(h);DSU d;vector<pair<int,int>> free;
 for(int j=0;j<m;j++)for(int i=0;i<h;i++)if(cols[j]>>i&1){B[i][j]=1;inc[i].push_back(j);if(!d.join(i,h+j))free.push_back({i,j});}
 vector<int> twos;for(int i=0;i<h;i++){assert((int)inc[i].size()==rowlen[i]);if(rowlen[i]==2)twos.push_back(i);}
 for(uint32_t dbl=0;dbl<(1u<<twos.size());dbl++){
  for(int z=0;z<(int)twos.size();z++){int i=twos[z];B[i][inc[i][0]]=1;B[i][inc[i][1]]=1;B[i][inc[i][dbl>>z&1]]=2;}
  // reset all non-tree signs before each doubled-coefficient choice.
  for(auto [i,j]:free)B[i][j]=abs(B[i][j]);
  uint32_t prev=0;for(uint32_t mask=0;mask<(1u<<free.size());mask++){
   uint32_t gray=mask^(mask>>1);if(mask){int k=__builtin_ctz(gray^prev);auto [i,j]=free[k];B[i][j]=-B[i][j];}prev=gray;inspect(B);
  }
  for(auto[i,j]:free)B[i][j]=abs(B[i][j]);
 }
}
void edges(vector<int>&cap,int i){while(i<h&&!cap[i])i++;if(i==h){signed_support();return;}int need=cap[i];cap[i]=0;function<void(int,int)>choose=[&](int j,int left){if(!left){edges(cap,i+1);return;}int total=0;for(int k=j;k<h;k++)total+=cap[k];if(total<left)return;for(int k=j;k<h;k++)if(cap[k]){cap[k]--;cols.push_back((1<<i)|(1<<k));choose(k,left-1);cols.pop_back();cap[k]++;}};choose(i+1,need);cap[i]=need;}
vector<int> heavy;
void heavycols(vector<int>&cap,int z,int prev){if(z==(int)heavy.size()){int sum=accumulate(cap.begin(),cap.end(),0);int maxc=*max_element(cap.begin(),cap.end());if(sum%2||maxc>sum/2)return;edges(cap,0);return;}int d=heavy[z];int start=z>0&&heavy[z-1]==d?prev:1;for(int mask=start;mask<(1<<h);mask++)if(__builtin_popcount((unsigned)mask)==d){bool ok=1;for(int i=0;i<h;i++)if((mask>>i&1)&&!cap[i]){ok=0;break;}if(!ok)continue;for(int i=0;i<h;i++)if(mask>>i&1)cap[i]--;cols.push_back(mask);heavycols(cap,z+1,mask);cols.pop_back();for(int i=0;i<h;i++)if(mask>>i&1)cap[i]++;}}
void partitions(int extra,int maxpart,int maxcols,const function<void()>&f){if(!extra){f();return;}if(!maxcols)return;for(int x=min(extra,maxpart);x>=1;x--){heavy.push_back(x+2);partitions(extra-x,x,maxcols-1,f);heavy.pop_back();}}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):11;h=argc>2?atoi(argv[2]):6;stopfirst=argc>3;assert(m<=M&&h<=H&&h<=10&&m<32);invs[1]=1;for(int i=2;i<P;i++)invs[i]=P-(P/i)*invs[P%i]%P;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++)for(int a:{1,-1})for(int b:{1,-1}){R r{};r[i]=1;r[j]=a;r[k]=b;allrows.push_back(r);}for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j)for(int s:{1,-1}){R r{};r[i]=2;r[j]=s;if(i>j&&s==-1)for(int k=0;k<m;k++)r[k]=-r[k];allrows.push_back(r);}
 int delta=4*h-2*m; if(delta<0){cerr<<"private bound excludes\n";return 0;}
 for(int s=0;s<=min(h,delta);s++)for(int u=0;u<=min(h,delta-s);u++){
  int p=h-u,q=m-p,extra=delta-s-u;if(q<0||extra<0)continue;
  for(int p2=max(0,p-(h-s));p2<=min(s,p);p2++){
   int p3=p-p2;rowlen.clear();privateflag.clear();for(int i=0;i<s;i++)rowlen.push_back(2),privateflag.push_back(i<p2);for(int i=0;i<h-s;i++)rowlen.push_back(3),privateflag.push_back(i<p3);
   vector<int>cap(h);cols.clear();for(int i=0;i<h;i++){cap[i]=rowlen[i]-privateflag[i];if(privateflag[i])cols.push_back(1<<i);}heavy.clear();partitions(extra,h-2,q,[&](){heavycols(cap,0,0);});
  }
 }
 cerr<<"m="<<m<<" h="<<h<<" supports="<<supports<<" supportbad="<<supportbad<<" signed="<<signeds<<" rankbad="<<rankbad<<" collapse="<<collapsebad<<" relbad="<<relbad<<" passes="<<passes<<" feasible="<<feas<<"\n";
}
