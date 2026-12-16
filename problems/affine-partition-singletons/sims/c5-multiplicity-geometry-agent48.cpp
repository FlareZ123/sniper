#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int q=17, V=83521;
using Vec=array<int,4>; using Line=array<int,18>;
int mod(int a){return (a%q+q)%q;}
int inv(int a){for(int i=1;i<q;i++)if(a*i%q==1)return i;abort();}
int code(Vec a){int r=0;for(int i=3;i>=0;i--)r=r*q+a[i];return r;}
Vec dec(int a){Vec r{};for(int i=0;i<4;i++){r[i]=a%q;a/=q;}return r;}
Vec add(Vec a, Vec b,int k=1){for(int i=0;i<4;i++)a[i]=mod(a[i]+k*b[i]);return a;}
Vec T(Vec a){return {mod(-a[3]),mod(a[0]-a[3]),mod(a[1]-a[3]),mod(a[2]-a[3])};}
Vec B(Vec a){for(int i=0;i<290;i++)a=add(a,T(a));return a;}
int norm(Vec a){for(int x:a)if(x){int k=inv(x);for(int &y:a)y=mod(k*y);return code(a);}abort();}
Line span(Vec a,Vec b){Line l;for(int k=0;k<q;k++)l[k]=norm(add(a,b,k));l[17]=norm(b);sort(l.begin(),l.end());assert(unique(l.begin(),l.end())==l.end());return l;}
int main(){
 vector<int> pts;for(int i=1;i<V;i++)if(norm(dec(i))==i)pts.push_back(i);assert(pts.size()==5220);
 vector<int> orb(V,-1), rg(V,-1);int np=0;for(int p:pts)if(orb[p]<0){auto a=dec(p);for(int k=0;k<5;k++){int c=norm(a);assert(orb[c]<0);orb[c]=np;a=T(a);}assert(norm(a)==p);np++;}assert(np==1044);
 set<Line> spreads;for(int p:pts){Vec a=dec(p),b=B(a);assert(norm(a)!=norm(b));spreads.insert(span(a,b));}assert(spreads.size()==290);
 int rid=0;vector<int> prow(290,-1);for(auto l:spreads){for(int p:l){assert(rg[p]<0);rg[p]=rid;}rid++;}
 int nr=0;for(auto l:spreads){int i=rg[l[0]];if(prow[i]>=0)continue;Vec a=dec(l[0]);for(int k=0;k<5;k++){int j=rg[norm(a)];assert(prow[j]<0);prow[j]=nr;a=T(a);}nr++;}assert(nr==58);
 // Reindex regular orbits cyclically by a field multiplication with quotient order 58.
 auto mul=[&](Vec x,Vec a){Vec b{};for(int k=0;k<4;k++){b=add(b,a,x[k]);a=T(a);}return b;};
 vector<int> cyclic(58,-1);int gen=0;for(int x=1;x<V;x++){Vec a={1,0,0,0};fill(cyclic.begin(),cyclic.end(),-1);int i=0;for(;i<58;i++){int j=prow[rg[norm(a)]];if(cyclic[j]>=0)break;cyclic[j]=i;a=mul(dec(x),a);}if(i==58){assert(prow[rg[norm(a)]]==prow[rg[1]]);gen=x;break;}}assert(gen);for(int&x:prow)x=cyclic[x];cout<<"cyclic generator "<<gen<<"\n";
 vector<Line> lines;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){vector<pair<int,int>> free;for(int c=i+1;c<4;c++)if(c!=j)free.push_back({0,c});for(int c=j+1;c<4;c++)free.push_back({1,c});int n=1;for(auto x:free)n*=q;for(int r=0;r<n;r++){Vec a{},b{};a[i]=b[j]=1;int s=r;for(auto [row,c]:free){(row?b:a)[c]=s%q;s/=q;}lines.push_back(span(a,b));}}
 sort(lines.begin(),lines.end());assert(lines.size()==89030);assert(unique(lines.begin(),lines.end())==lines.end());
 vector<int> rt(290,-1); for(int p:pts)rt[rg[p]]=rg[norm(T(dec(p)))];
 map<Line,vector<int>> groups;
 map<int,int> allhist,goodhist;vector<Line> qlines;vector<unsigned long long> footprints;vector<int> regidx;set<Line> uniq;
 for(auto l:lines){Line m=l;auto k=l;for(int t=1;t<5;t++){for(int& x:k)x=norm(T(dec(x)));sort(k.begin(),k.end());m=min(m,k);}if(l!=m)continue;Line o=l;unsigned long long mask=0;for(int& p:o){mask|=1ULL<<prow[rg[p]];p=orb[p];}sort(o.begin(),o.end());int width=__builtin_popcountll(mask);allhist[width]++;if(unique(o.begin(),o.end())!=o.end())continue;goodhist[width]++;if(width==1)regidx.push_back(qlines.size());qlines.push_back(o);footprints.push_back(mask);uniq.insert(o);if(width>1){Line R=l;for(int &p:R)p=rg[p];sort(R.begin(),R.end());assert(unique(R.begin(),R.end())==R.end());Line C=R;for(int t=1;t<5;t++){for(int& x:R)x=rt[x];sort(R.begin(),R.end());C=min(C,R);}groups[C].push_back(qlines.size()-1);}}
 cout<<"points "<<pts.size()<<" pointorbits "<<np<<" lineorbits "<<accumulate(allhist.begin(),allhist.end(),0,[](int a,auto b){return a+b.second;})<<" admissible "<<qlines.size()<<" distinct incidence "<<uniq.size()<<" reg "<<regidx.size()<<"\n";
 for(auto [k,v]:allhist)cout<<k<<" "<<v<<" "<<goodhist[k]<<"\n";
 // A quotient line packing block list and original quotient-incidence lines, including repeated point orbits.
 FILE *f=fopen("c5-data.txt","w");fprintf(f,"%zu %zu\n",qlines.size(),regidx.size());for(int i:regidx)fprintf(f,"%d ",i);fprintf(f,"\n");for(int i=0;i<(int)qlines.size();i++){fprintf(f,"%llu",footprints[i]);for(int x:qlines[i])fprintf(f," %d",x);fprintf(f,"\n");}fclose(f);
 f=fopen("c5-multiplicity.txt","w");fprintf(f,"%zu\n",groups.size());for(auto& [R,g]:groups){array<int,58> cnt{};for(int x:R)cnt[prow[x]]++;for(int x:cnt)fprintf(f,"%d ",x);fprintf(f,"\n");}fclose(f);
 f=fopen("c5-groups.txt","w");fprintf(f,"%zu\n",groups.size());for(auto& [R,g]:groups){fprintf(f,"%zu",g.size());for(int i:g)fprintf(f," %d",i);fprintf(f,"\n");}fclose(f);
 f=fopen("c5-all.txt","w");for(auto l:lines){for(int& p:l)p=orb[p];sort(l.begin(),l.end());for(int p:l)fprintf(f,"%d ",p);fprintf(f,"\n");}fclose(f);
}
