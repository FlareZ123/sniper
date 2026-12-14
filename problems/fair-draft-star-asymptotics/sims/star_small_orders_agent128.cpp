// Exact finite count-domain and center-bin packing certificate.
// Compile: g++ -O3 -std=c++17 star_small_orders_agent128.cpp -o star_small
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool gap(int p,int q,int m){
    if(q<=p+1)return true;
    ll d=q-p-1;
    return 2*d*m<=2LL*p*p+4LL*p*d+d*(d-1);
}
bool allowed(int p,int q,int m){return gap(p,q,m)&&gap(q,p,m);}
void countDomain(int n){
    int N=n-1,mm=0,pmax=0,qmax=0,unbalanced=0,exc=0,num=0;
    for(int m=4*N+3;m<170*n-153;m++)for(int p=2;p<=m-N;p++){
        if(1LL*p*(p+1)*n>1LL*m*(m+1)+2LL*N*(m-p+1))continue;
        int lo=1,hi=min(p,m-p-N+1);
        if(lo>hi||!allowed(p,hi,m))continue;
        while(lo<hi){int mid=(lo+hi)/2;if(allowed(p,mid,m))hi=mid;else lo=mid+1;}
        int qlo=lo;
        lo=min(p,m-p-N+1);hi=m-p-N+1;
        while(lo<hi){int mid=(lo+hi+1)/2;if(allowed(p,mid,m))lo=mid;else hi=mid-1;}
        int qhi=lo;
        qhi=min(qhi,m-p-(N-1)*qlo);
        if(qhi<qlo||1LL*N*qhi<m-p||1LL*N*qlo>m-p)continue;
        lo=qlo;hi=qhi;
        auto chron=[&](int q){
            return 1LL*(p+q)*(p+q+1)*n<=2LL*m*(m+1)+4LL*N*(m-p+1)+2LL*n*(m-q+1);
        };
        if(!chron(lo))continue;
        while(lo<hi){int mid=(lo+hi+1)/2;if(chron(mid))lo=mid;else hi=mid-1;}
        qhi=lo;if(1LL*N*qhi<m-p)continue;
        int Q=p+qhi,l=(m-Q)/3+1,X=0;
        if(5*Q>2*m+28){
            for(int k=4;k<=qhi;k++){
                if(1LL*(k-2)*(2*l+k-1)<=2LL*l+qhi-2)X=k-3;
                else break;
            }
        }
        if(m>6*n-4+Q+3*X)continue;
        mm=max(mm,m);pmax=max(pmax,p);qmax=max(qmax,qhi);num++;
        if(qlo<p-1||qhi>p+1)unbalanced++;
        if(X>0)exc++;
    }
    printf("count n=%d m<=%d p<=%d q<=%d pairs=%d unbalanced=%d exceptional=%d\n",n,mm,pmax,qmax,num,unbalanced,exc);
    const int wantM[]={77,83,89}, wantPairs[]={65,69,73};
    assert(n>=11&&n<=13&&mm==wantM[n-11]&&num==wantPairs[n-11]);
    assert(pmax==7&&qmax==8&&unbalanced==0&&exc==0);
}
constexpr int K=9;
using Vec=array<int,K>;
struct Type {Vec r{},d{},j{},k{}; int q,p,early,last,edgeF,edgeR;};
struct Row{const Type* t; int base,adj;};
vector<Type> makeTypes(int p,int q){
    vector<Type> out; Vec r{};
    auto rec=[&](auto&&self,int a,int left)->void{
        if(a<p){for(int i=0;i<=left;i++){r[a]=i;self(self,a+1,left-i);}return;}
        r[p]=left;Type t{};t.r=r;t.p=p;t.q=q;
        t.early=accumulate(r.begin(),r.begin()+p-1,0);t.last=q-r[p];
        Vec starts{},ends{},ks{};int seen=0;
        for(int j=0;j<=p;j++){
            starts[j]=min(j,p-1)-seen;
            if(j>0){t.edgeF+=starts[j];t.edgeR+=min(seen,q-1)-j;}
            for(int v=1;v<=r[j];v++){t.edgeF+=starts[j]-v;t.edgeR+=min(seen+v,q-1)-j;}
            seen+=r[j];ends[j]=min(j,p-1)-seen;ks[j]=min(seen,q-1)-j;
        }
        int F=ends[p],R=ks[p];
        for(int j=p;j>=0;j--){
            t.j[j]=max(ends[j],F);t.d[j]=max(starts[j],F)-t.j[j];
            F=max(F,starts[j]);R=max(R,ks[j]);t.k[j]=R;
        }
        out.push_back(t);
    };rec(rec,0,q);return out;
}
map<pair<int,int>,vector<Type>> cache;
const vector<Type>& types(int p,int q){
    auto key=make_pair(p,q);if(!cache.count(key))cache[key]=makeTypes(p,q);return cache[key];
}
int C2(int x){return x*(x-1)/2;}
struct Group{int q,k,lo,hi;};
long long profiles=0,filter1=0,filter2=0,packing=0,leaves=0,nodes=0;
vector<Row> rowsFor(int p,const Vec&L,Group g){
    vector<Row> out;
    for(auto& t:types(p,g.q)){
        if(t.early<g.lo||t.early>g.hi)continue;
        int f=t.edgeF,b=t.edgeR,adj=0;bool ok=true;
        for(int j=0;j<=p;j++){
            if(t.r[j]>L[j]){ok=false;break;}
            f+=(L[j]-t.r[j])*t.j[j];b+=(L[j]-t.r[j])*t.k[j];adj+=C2(t.d[j]);
        }
        if(ok&&f<=0&&b<=0)out.push_back({&t,f,f-adj});
    }return out;
}
struct Solver{
    int p;Vec L;vector<vector<Row>> options;vector<Vec> minR,maxR,minD;
    vector<int> minAdj,gstart;
    bool solve(){
        int n=options.size();minR.resize(n+1);maxR.resize(n+1);minD.resize(n+1);minAdj.assign(n+1,0);
        for(int i=n-1;i>=0;i--){
            minR[i]=minR[i+1];maxR[i]=maxR[i+1];minD[i]=minD[i+1];minAdj[i]+=minAdj[i+1];
            for(int j=0;j<=p;j++){
                int lo=1000,hi=0,dl=1000;
                for(auto row:options[i]){lo=min(lo,row.t->r[j]);hi=max(hi,row.t->r[j]);dl=min(dl,row.t->d[j]);}
                minR[i][j]+=lo;maxR[i][j]+=hi;minD[i][j]+=dl;
            }
            int ad=100000;for(auto row:options[i])ad=min(ad,row.adj);minAdj[i]+=ad;
        }
        Vec d{};return rec(0,0,L,d,0);
    }
    bool rec(int i,int lower,Vec rem,Vec d,int adj){
        nodes++;
        for(int j=0;j<=p;j++)if(rem[j]<minR[i][j]||rem[j]>maxR[i][j])return false;
        int LB=adj+minAdj[i];
        for(int j=0;j<=p;j++)LB+=C2(d[j]+minD[i][j]);
        if(LB>0)return false;
        if(i==(int)options.size()){leaves++;return true;}
        if(i==0||gstart[i]!=gstart[i-1])lower=0;
        for(int k=lower;k<(int)options[i].size();k++){
            const Row&row=options[i][k];Vec nr=rem,nd=d;bool ok=true;
            for(int j=0;j<=p;j++){nr[j]-=row.t->r[j];nd[j]+=row.t->d[j];if(nr[j]<0){ok=false;break;}}
            if(ok&&rec(i+1,k,nr,nd,adj+row.adj))return true;
        }return false;
    }
};
bool checkProfile(int p,const Vec& L,vector<Group> groups){
    profiles++;vector<pair<vector<Row>,int>> opts;
    Vec lo{},hi{},dmin{};int adj=0;
    for(auto g:groups){
        if(!g.k)continue;auto rows=rowsFor(p,L,g);if(rows.empty())return false;
        for(int j=0;j<=p;j++){
            int l=1000,h=0,dl=1000;
            for(auto row:rows){l=min(l,row.t->r[j]);h=max(h,row.t->r[j]);dl=min(dl,row.t->d[j]);}
            lo[j]+=g.k*l;hi[j]+=g.k*h;dmin[j]+=g.k*dl;
        }
        int a=100000;for(auto row:rows)a=min(a,row.adj);adj+=g.k*a;opts.push_back({move(rows),g.k});
    }
    filter1++;
    for(int j=0;j<=p;j++)if(L[j]<lo[j]||L[j]>hi[j])return false;
    for(int j=0;j<=p;j++)adj+=C2(dmin[j]);
    if(adj>0)return false;filter2++;
    sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.first.size()<b.first.size();});
    Solver s;s.p=p;s.L=L;int id=0;
    for(auto &o:opts){for(int k=0;k<o.second;k++){s.options.push_back(o.first);s.gstart.push_back(id);}id++;}
    if(s.solve()){packing++;return true;}return false;
}
int main(int argc,char**argv){
    assert(argc==2);
    for(int n=11;n<=13;n++)countDomain(n);
    ifstream in(argv[1]);assert(in.good());
    int N,p,M,L,S0,SA,SF,H,X,Z,cases=0;
    while(in>>N>>p>>M>>L>>S0>>SA>>SF>>H>>X>>Z){
        assert(p==4&&N==L+S0+SA+SF+H&&N>=10&&N<=12);cases++;
        vector<Group> groups={{3,L,3,3},{4,S0,0,2},{4,SA,3,3},{4,SF,4,4},{5,H,0,2}};
        Vec bins{};bins[3]=Z-X;bins[4]=M-Z;
        for(int i=0;i<=X;i++)for(int j=0;j<=X-i;j++){
            bins[0]=i;bins[1]=j;bins[2]=X-i-j;
            assert(!checkProfile(p,bins,groups));
        }
    }
    assert(in.eof()&&cases==276&&profiles==87233&&filter1==68537&&filter2==13934&&packing==0&&leaves==0&&nodes==13143916);
    printf("profiles=%lld allgroups=%lld basic=%lld packing=%lld leaves=%lld nodes=%lld\n",profiles,filter1,filter2,packing,leaves,nodes);
}
