// Gap-one separator profile certificate, Agent 3, 2026-12-13.
// Integer-only grouped enumeration. All modes are sufficient path criteria.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using namespace std;using ll=long long;
struct P{int f,r,s;auto tup()const{return tie(f,r,s);}bool operator<(const P&o)const{return tup()<o.tup();}bool operator==(const P&o)const{return tup()==o.tup();}};
vector<P> types(int c,int cap){vector<P> v,m;for(int f=2;f<=cap;f++)for(int r=1;r<=cap;r++)if(f+r>=c+2||f==cap||r==cap)v.push_back({f,r,0});for(int f=2;f<=c;f++)v.push_back({min(f,cap),min(c+1-f,cap),1});sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());for(P p:v){bool ok=true;for(P q:v)if(!(p==q)&&(p.r==1)==(q.r==1)&&q.f<=p.f&&q.r<=p.r&&q.s<=p.s){ok=false;break;}if(ok)m.push_back(p);}return m;}
// hF,hR,weakF,weakR,reserveSatF,reserveSatR; reserve=-1 means no saturated port.
using Key=array<int,6>;using Groups=map<Key,vector<vector<P>>>;
int d(P p,int e){return e?p.r:p.f;}
Key key(const vector<P>&p){int c=p.size();Key k{0,0,0,0,-1,-1};bool sat=any_of(p.begin(),p.end(),[](P x){return x.s;});for(int e=0;e<2;e++){int smin=1000;for(P x:p)if(x.s)smin=min(smin,d(x,e));if(sat)k[4+e]=0;for(int j=1;j<=c;j++){int n=count_if(p.begin(),p.end(),[&](P x){return d(x,e)>=j+1;});int w=count_if(p.begin(),p.end(),[&](P x){return d(x,e)>=j;});if(n>=j)k[e]=j;if(w>=j)k[2+e]=j;if(sat&&n-int(smin>=j+1)>=j)k[4+e]=j;}}return k;}
void rec(Groups&out,const vector<P>&ts,vector<P>&p,int n,int lo){if((int)p.size()==n){out[key(p)].push_back(p);return;}for(int i=lo;i<(int)ts.size();i++){p.push_back(ts[i]);rec(out,ts,p,n,i);p.pop_back();}}
Groups groups(int c,int cap){Groups g;vector<P>p;rec(g,types(c,cap),p,c,0);return g;}
struct Mode{int need,degree;};vector<Mode> modes(int j,int eps){if(j<=2)return {{0,1000}};vector<Mode>out{{j+1-2*eps,j+1}};if(j>=4)out.push_back({max(2*j-1,j+4)-2*eps-j,j+2});return out;}
int need(int j,int eps){int t=1000;for(auto m:modes(j,eps))t=min(t,m.need);return t;}
bool generic(int k,int a,int g,Key A,Key B){
 // One-shore shortcut weak H count holds at capacity >=3.
 if(g>=3&&(B[2]>=g+1||A[3]>=g+1))return true;
 if(k-g>=3&&(A[2]>=k-g+1||B[3]>=k-g+1))return true;
 for(int o=0;o<2;o++){auto F=o?A:B,R=o?B:A;int cf=o?a:k-a,cr=k-cf,t=o?k-g:g,u=k-t-2;
  for(int b=0;b<=2;b++)for(int j=0;j<=t-b;j++){int l=t-b-j;if(j>F[0]||l>R[1]||need(j,1)+need(l,0)>u)continue;
   if(b==0)return true;
   if(cf-j<b||cr-l<b)continue;
   if(b==1&&(F[4]>=j||R[5]>=l))return true;
   if(b==2&&F[4]>=j&&R[5]>=l)return true;
  }
 }
 return false;
}
// Endpoint-retention certificates with 0,1,2 separator bridges.
bool routes(const vector<P>&A,const vector<P>&B,int k,int g){
 for(int o=0;o<2;o++){
  const auto&F=o?A:B;const auto&R=o?B:A;int cf=F.size(),t0=o?k-g:g,u=k-t0-2;vector<P>p=F;p.insert(p.end(),R.begin(),R.end());
  int np=count_if(p.begin(),p.end(),[](P x){return x.r==1;});
  for(int b=0;b<=2;b++)for(int j=0;j<=t0-b;j++){int l=t0-b-j;int nf=count_if(F.begin(),F.end(),[&](P x){return x.f>=j+1;});int nr=count_if(R.begin(),R.end(),[&](P x){return x.r>=l+1;});if(nf<j||nr<l)continue;
   for(int x=0;x<k;x++)for(int y=x+1;y<k;y++){
    auto test=[&](int w,int z){ // endpoint pairs x,y (F), w,z (R)
      int mask=(1<<x)|(1<<y)|(1<<w)|(1<<z),nf0=nf,nr0=nr,npa=np;for(int i=0;i<k;i++)if(mask>>i&1){if(i<cf)nf0-=p[i].f>=j+1;else nr0-=p[i].r>=l+1;npa-=p[i].r==1;}
      if(nf0<j||nr0<l)return false;
      // All j+l internal R/F ports chosen by degree thresholds. R internal never private.
      // F internal may be private to R; for a safe lower count of spare private labels,
      // subtract at most j, or use only nonprivate qualifying F ports to improve it.
      int nonpriv=0;for(int i=0;i<cf;i++)if(!(mask>>i&1)&&p[i].f>=j+1&&p[i].r>1)nonpriv++;
      int used=max(0,j-nonpriv),extra=npa-used;if(extra<0||extra>u)return false;
      int n=u-extra;
      for(auto mf:modes(j,1))for(auto mr:modes(l,0)){
       int ef=(p[x].f>=mf.degree)+(p[y].f>=mf.degree),er=(p[w].r>=mr.degree)+(p[z].r>=mr.degree);
       // R retained private endpoints already counted in np; only high-degree endpoints counted here.
       if(max(0,mf.need-ef-extra)+max(0,mr.need-er-np)<=n)return true;
      }
      return false;
    };
    if(b==0){if(test(x,y))return true;}
    else if(b==1){for(int s:{x,y}){int f=(s==x?y:x);if(f>=cf)continue;for(int r=cf;r<k;r++)if(r!=s&&r!=f&&(p[f].s||p[r].s)&&test(s,r))return true;}}
    else if(x<cf&&y<cf){for(int w=cf;w<k;w++)for(int z=w+1;z<k;z++)if((((p[x].s||p[w].s)&&(p[y].s||p[z].s))||((p[x].s||p[z].s)&&(p[y].s||p[w].s)))&&test(w,z))return true;}
   }
  }
 }
 return false;
}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):9;bool detail=argc>2;ll sum=0,bad=0;for(int a=0;a<=k/2;a++){auto A=groups(a,k/2+3),B=groups(k-a,k/2+3);for(int g=k/2;g<=(k+1)/2;g++){ll n=0,ng=0,nr=0,nb=0;for(auto&[ka,pa]:A)for(auto&[kb,pb]:B){ll m=(ll)pa.size()*pb.size();n+=m;if(generic(k,a,g,ka,kb)){ng+=m;continue;}if(!detail){nb+=m;continue;}for(auto&x:pa)for(auto&y:pb){if(routes(x,y,k,g)){nr++;continue;}nb++;cout<<"R "<<k<<" "<<a<<" "<<g;for(P p:x)cout<<" "<<p.f<<" "<<p.r<<" "<<p.s;for(P p:y)cout<<" "<<p.f<<" "<<p.r<<" "<<p.s;cout<<"\n";}}sum+=n;bad+=nb;cerr<<"k="<<k<<" a="<<a<<" g="<<g<<" total="<<n<<" generic="<<ng<<" endpoints="<<nr<<" fail="<<nb<<endl;}}cerr<<"TOTAL "<<sum<<" FAIL "<<bad<<endl;}
