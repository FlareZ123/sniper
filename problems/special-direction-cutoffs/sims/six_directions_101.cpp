
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
int p;
int mod(long long x){int y=x%p;return y<0?y+p:y;}
int pw(int x,int d){int r=1;while(d--)r=mod(r*x);return r;}
bool prime(int x){for(int i=2;i*i<=x;i++)if(x%i==0)return false;return x>=2;}
vector<int> reps(int d){
  vector<int> v;vector<bool> used(p);
  for(int a=1;a<p;a++)if(!used[a]){
    v.push_back(a);for(int x=1;x<p;x++)used[mod(a*pw(x,d))]=true;
  }
  return v;
}
using Profiles=vector<vector<set<int>>>;
void add_base(Profiles &out,int d,const vector<int>& r){
  vector<int> hist(p);
  long long s=0,q=0;
  for(int x:r){++hist[x];s+=x;q+=x*x;}
  for(int c=0;c<p;c++){
    assert(s%p==0);
    int n=s/p;
    if(n>=1&&2*n<p){
      long long V=q-(long long)p*n*n;
      assert(V>=0);
      if(p>2*d+1)assert(V%p==0);
      out[d][n].insert(V);
    }
    int z=hist[p-1-c];
    q+=2*s+p-(long long)p*p*z;
    s+=p-(long long)p*z;
  }
}
Profiles gen(){
  Profiles out(5,vector<set<int>>(p/2+1));
  vector<int> r(p);
  vector<int> powers[5];for(int d=1;d<=4;d++){powers[d].resize(p);for(int x=0;x<p;x++)powers[d][x]=pw(x,d);}
  for(int d=1;d<=4;d++)for(int a:reps(d)){
    for(int b=0;b<(d==4?p:1);b++)
      for(int c=0;c<(d>=3?p:1);c++){
        for(int x=0;x<p;x++)r[x]=mod(a*powers[d][x]+b*powers[2][x]+c*x);
        add_base(out,d,r);
      }
  }
  return out;
}
bool reach_rec(const vector<int>&v,int k,int target,int start=0){
  if(k==0)return target==0;
  if(start>=int(v.size())||k*v[start]>target||k*v.back()<target)return false;
  if(k==1)return binary_search(v.begin()+start,v.end(),target);
  for(int i=start;i<int(v.size())&&k*v[i]<=target;i++){
    if(v[i]+(k-1)*v.back()<target)continue;
    if(reach_rec(v,k-1,target-v[i],i))return true;
  }
  return false;
}

#include <unordered_map>
#include <tuple>
using Arr=array<int,6>;
struct Prof{int b,c,d,v;};
using PList=vector<Prof>;
using Table=vector<vector<PList>>; // n,a
int inverse(int a){assert(mod(a));return pw(mod(a),p-2);}
array<int,2> form(int t){return t==p?array<int,2>{0,1}:array<int,2>{1,t};}
int det(array<int,2> a,array<int,2> b){return mod(a[0]*b[1]-a[1]*b[0]);}
int change(int t,int a,int b,int c){
  auto T=form(t),A=form(a),B=form(b),C=form(c);
  int d=det(T,A);if(!d)return p;
  return mod(det(T,B)*det(C,A)*inverse(mod(d*det(C,B))));
}
vector<Arr> orbit_reps(){
  set<array<int,3>> seen;vector<Arr> ans;
  for(int s=2;s<p;s++)for(int t=s+1;t<p;t++)for(int u=t+1;u<p;u++){
    if(seen.count({s,t,u}))continue;
    Arr v={p,0,1,s,t,u};ans.push_back(v);
    for(int a:v)for(int b:v)if(b!=a)for(int c:v)if(c!=a&&c!=b){
      vector<int> w;for(int x:v){int y=change(x,a,b,c);if(y!=p&&y!=0&&y!=1)w.push_back(y);}
      assert(w.size()==3);sort(w.begin(),w.end());seen.insert({w[0],w[1],w[2]});
    }
  }
  assert(seen.size()==(size_t)(p-2)*(p-3)*(p-4)/6);
  return ans;
}
Table quartic_tables(const vector<int>&caps){
  Table out(p/2+1,vector<PList>(p));
  vector<int> t2(p),t4(p);for(int x=0;x<p;x++){t2[x]=pw(x,2);t4[x]=pw(x,4);}
  for(int a=1;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++){
    vector<int> hist(p);long long s=0,q=0;
    for(int x=0;x<p;x++){int r=mod(a*t4[x]+b*t2[x]+c*x);hist[r]++;s+=r;q+=r*r;}
    for(int d=0;d<p;d++){
      assert(s%p==0);int n=s/p;
      if(n>=1&&2*n<p&&caps[n]>=0){
        long long V=q-(long long)p*n*n;assert(V%p==0&&V>=0);
        if(V/p<=caps[n])out[n][a].push_back({b,c,d,int(V/p)});
      }
      int z=hist[p-1-d];q+=2*s+p-(long long)p*p*z;s+=p-(long long)p*z;
    }
  }
  return out;
}
Arr leading(const Arr&dirs,int L){
  Arr a;a[0]=mod(-L);
  for(int i=1;i<6;i++){
    int prod=1;for(int j=1;j<6;j++)if(i!=j)prod=mod(prod*(dirs[i]-dirs[j]));
    a[i]=mod(L*inverse(prod));
  }
  for(int r=0;r<=4;r++){
    int sum=0;for(int i=1;i<6;i++)sum=mod(sum+a[i]*pw(dirs[i],r));
    if(r==4)sum=mod(sum+a[0]);
    assert(sum==0);
  }
  return a;
}
bool verify(const Arr&dirs,const Arr&a,int n,const array<Prof,6>&pr){
  vector<array<int,2>> pts;
  for(int x=0;x<p;x++)for(int y=0;y<p;y++){
    int W=0;
    for(int i=0;i<6;i++){
      int l=dirs[i]==p?y:mod(x+dirs[i]*y);
      W+=mod(a[i]*pw(l,4)+pr[i].b*pw(l,2)+pr[i].c*l+pr[i].d);
    }
    assert(W==5*n||W==5*n+p);
    if(W==5*n+p)pts.push_back({x,y});
  }
  assert(pts.size()==(size_t)p*n);
  vector<int> spec;
  for(int t=0;t<=p;t++){
    vector<int> hist(p);for(auto pt:pts)++hist[t==p?pt[1]:mod(pt[0]+t*pt[1])];
    if(!all_of(hist.begin(),hist.end(),[&](int v){return v==n;}))spec.push_back(t);
  }
  Arr temp=dirs;sort(temp.begin(),temp.end());assert(equal(spec.begin(),spec.end(),temp.begin(),temp.end()));
  cout<<"WITNESS p="<<p<<" n="<<n<<" dirs:";
  for(int d:dirs)cout<<" "<<d;cout<<" leading:";
  for(int x:a)cout<<" "<<x;
  cout<<" profiles (b,c,d,v):";for(auto x:pr)cout<<" ("<<x.b<<","<<x.c<<","<<x.d<<","<<x.v<<")";
  cout<<" size "<<pts.size()<<endl;return true;
}

array<array<int,3>,3> invert3(array<array<int,3>,3> A){
 array<array<int,6>,3> M{};
 for(int i=0;i<3;i++){for(int j=0;j<3;j++)M[i][j]=A[i][j];M[i][i+3]=1;}
 for(int j=0;j<3;j++){
   int k=j;while(k<3&&!M[k][j])k++;assert(k<3);swap(M[j],M[k]);
   int inv=inverse(M[j][j]);for(auto& x:M[j])x=mod(x*inv);
   for(int i=0;i<3;i++)if(i!=j){int v=M[i][j];for(int c=0;c<6;c++)M[i][c]=mod(M[i][c]-v*M[j][c]);}
 }
 array<array<int,3>,3> B{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)B[i][j]=M[i][j+3];return B;
}
struct Reduced{int c0,c1,d,v;};
uint64_t en4(int x,int y,int z,int v){return ((uint64_t(v)*p+x)*p+y)*p+z;}
bool group_search(int primep,bool even=false,int nstart=0){
 p=primep;auto opts=gen();
 vector<int> caps(p/2+1,-1),validn;
 for(int n=1;n<=p/2;n++){
  int target=p*n*(p-n);
  vector<int> h(opts[4][n].begin(),opts[4][n].end());
  if(reach_rec(h,6,target)&&n>=nstart){caps[n]=(target-5*h[0])/p;validn.push_back(n);}
 }
 auto tab=quartic_tables(caps);auto D=orbit_reps();auto reps4=reps(4);
 cout<<"group search p="<<p<<" even="<<even<<" orbits="<<D.size()<<endl;
 for(int n:validn){
  uint64_t groups=0,leftcount=0,rightcount=0,cases=0;
  int T=n*(p-n);
  // Group by b, storing c,d and V. Sort by V.
  using GP=vector<PList>;
  vector<GP> all(p,GP(p));
  for(int a=1;a<p;a++)for(auto pr:tab[n][a])if(!even||!pr.c)all[a][pr.b].push_back(pr);
  for(auto& g:all)for(auto& ls:g)sort(ls.begin(),ls.end(),[](auto x,auto y){return x.v<y.v;});
  for(auto dirs:D)for(int L:reps4){
   auto a=leading(dirs,L);array<const GP*,6> g;
   for(int i=0;i<6;i++)g[i]=&all[a[i]];
   array<array<int,3>,3> A,B;
   for(int i=0;i<3;i++)for(int side=0;side<2;side++){
     auto u=form(dirs[i+3*side]);array<int,3> c={mod(u[0]*u[0]),mod(u[0]*u[1]),mod(u[1]*u[1])};
     for(int j=0;j<3;j++)(side?B:A)[j][i]=c[j];
   }
   auto BI=invert3(B);array<array<int,3>,3> M{};
   for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)M[i][j]=mod(M[i][j]-BI[i][k]*A[k][j]);
   cases++;
   for(int b0=0;b0<p;b0++)if(!(*g[0])[b0].empty())
    for(int b1=0;b1<p;b1++)if(!(*g[1])[b1].empty())
     for(int b2=0;b2<p;b2++)if(!(*g[2])[b2].empty()){
      int b[6]={b0,b1,b2,0,0,0};
      for(int i=0;i<3;i++)b[i+3]=mod(M[i][0]*b0+M[i][1]*b1+M[i][2]*b2);
      array<const PList*,6> ls;
      bool ok=true;int mv=0;
      for(int i=0;i<6;i++){ls[i]=&(*g[i])[b[i]];if(ls[i]->empty()){ok=false;break;}mv+=ls[i]->front().v;}
      if(!ok||mv>T)continue;
      groups++;
      int slack=T-mv;
      int ml=ls[0]->front().v+ls[1]->front().v+ls[2]->front().v;
      int mr=mv-ml;
      array<vector<Reduced>,6> R;
      for(int i=0;i<6;i++){
       auto uv=form(dirs[i]);for(auto pr:*ls[i])if(pr.v<=ls[i]->front().v+slack)
         R[i].push_back({mod(pr.c*uv[0]),mod(pr.c*uv[1]),pr.d,pr.v});else break;
      }
      bool swapSides=R[0].size()*R[1].size()*R[2].size()>R[3].size()*R[4].size()*R[5].size();
      int l=swapSides?3:0,r=3-l;
      int lm=swapSides?mr:ml,rm=swapSides?ml:mr;
      unordered_map<uint64_t,array<int,3>> H;
      for(int i=0;i<(int)R[l].size();i++)for(int j=0;j<(int)R[l+1].size();j++){
       auto x=R[l][i],y=R[l+1][j];
       if(x.v+y.v+R[l+2][0].v>T-rm)break;
       for(int k=0;k<(int)R[l+2].size();k++){
        auto z=R[l+2][k];int v=x.v+y.v+z.v;
        if(v>T-rm)break;
        H.emplace(en4(mod(x.c0+y.c0+z.c0),mod(x.c1+y.c1+z.c1),mod(x.d+y.d+z.d),v),array<int,3>{i,j,k});
        leftcount++;
       }
      }
      for(int i=0;i<(int)R[r].size();i++)for(int j=0;j<(int)R[r+1].size();j++){
       auto x=R[r][i],y=R[r+1][j];
       if(x.v+y.v+R[r+2][0].v>T-lm)break;
       for(int k=0;k<(int)R[r+2].size();k++){
        auto z=R[r+2][k];int v=T-x.v-y.v-z.v;
        if(v<lm)break;
        rightcount++;
        auto it=H.find(en4(mod(-x.c0-y.c0-z.c0),mod(-x.c1-y.c1-z.c1),mod(5*n-x.d-y.d-z.d),v));
        if(it!=H.end()){
         array<Prof,6> pr;
         for(int q=0;q<3;q++)pr[l+q]=(*ls[l+q])[it->second[q]];
         pr[r]=(*ls[r])[i];pr[r+1]=(*ls[r+1])[j];pr[r+2]=(*ls[r+2])[k];
         verify(dirs,a,n,pr);
         cout<<"groups checked "<<groups<<" left "<<leftcount<<" right "<<rightcount<<endl;
         return true;
        }
       }
      }
     }
  }
  cout<<"completed n="<<n<<" cases="<<cases<<" groups="<<groups<<" left="<<leftcount<<" right="<<rightcount<<endl;
 }
 return false;
}

void moment_scan(){
  const set<int> boundary={23,29,31,37,41,43};
  for(p=23;p<=143;p++)if(prime(p)){
    auto out=gen();
    vector<int> low_n, high_n;
    for(int n=1;n<=p/2;n++){
      int target=p*n*(p-n);
      set<int> low=out[1][n];low.insert(out[2][n].begin(),out[2][n].end());low.insert(out[3][n].begin(),out[3][n].end());
      vector<int> l(low.begin(),low.end()),h(out[4][n].begin(),out[4][n].end());
      if(reach_rec(l,6,target))low_n.push_back(n);
      if(reach_rec(h,6,target))high_n.push_back(n);
    }
    cout<<"MOMENTS p="<<p<<" low:";
    for(int n:low_n)cout<<" "<<n;
    cout<<" quartic:";for(int n:high_n)cout<<" "<<n;cout<<endl;
    if(p==23)assert((low_n==vector<int>{11}));else assert(low_n.empty());
    assert(high_n.empty()==!boundary.count(p));
  }
}
int main(){
  moment_scan();
  for(int q:{43,41,37,31,29,23})assert(!group_search(q));
  assert(group_search(19));
  cout<<"PASS: quartic boundary exclusions, moment sieve, and explicit p=19 witness."<<endl;
  cout<<"Run six_directions_cubic23_101.py for the separate cubic residual."<<endl;
}
