#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <functional>
using namespace std;
using V=array<long long,6>; using B=vector<V>;
int pivot(const V& v){for(int i=0;i<6;i++)if(v[i])return i;return 6;}
V norm(V v){long long g=0;for(auto a:v)g=gcd(g,a);if(!g)return v;if(v[pivot(v)]<0)g=-g;for(auto &a:v)a/=g;return v;}
V lin(V v,const V&r,long long n,long long m){for(int j=0;j<6;j++){__int128 t=(__int128)n*v[j]-(__int128)m*r[j];if(t>INT64_MAX||t< -(__int128)INT64_MAX)abort();v[j]=t;}return norm(v);}
V red(const B& b,V v){for(const auto&r:b){int i=pivot(r);if(v[i])v=lin(v,r,r[i],v[i]);}return v;}
B add(B b,V v){v=norm(red(b,v));int i=pivot(v);if(i==6)return b;for(auto &r:b)if(r[i])r=lin(r,v,v[i],r[i]);b.push_back(v);sort(b.begin(),b.end(),[](auto&x,auto&y){return pivot(x)<pivot(y);});return b;}
V sub(V a,V b){for(int i=0;i<6;i++)a[i]-=b[i];return a;}
V vadd(V a,V b){for(int i=0;i<6;i++)a[i]+=b[i];return a;}
V twice(V a){for(auto &v:a)v*=2;return a;}
V unit(int i){V a{};a[i]=1;return a;}
vector<array<V,4>> X;vector<V> F;array<array<array<V,4>,3>,11> Y;array<array<V,3>,11>Z;
long long nodes=0,flats=0;bool valid(const B& b){if(b.size()==6)return false;for(auto&v:F)if(pivot(red(b,v))==6)return false;return true;}
using P=array<vector<V>,3>;
bool dfs(const B&,int,const P&,const vector<V>&);
bool palette(const B& b,int i,int w,int j,P p,const vector<V>& z){
    if(j==3){auto zz=z;zz.push_back(Z[i][w]);return dfs(b,i+1,p,zz);}
    V y=Y[i][w][j+1];
    // Already equal on this entire flat: reuse representative.
    for(auto& v:p[j])if(pivot(red(b,sub(y,v)))==6)return palette(b,i,w,j+1,p,z);
    if(p[j].size()<3){auto pp=p;pp[j].push_back(y);if(palette(b,i,w,j+1,pp,z))return true;}
    for(auto& v:p[j]){
        B c=add(b,sub(y,v));if(!valid(c))continue;bool ok=true;
        for(int a=0;a<(int)z.size();a++){
            if(pivot(red(c,sub(Z[i][w],z[a])))==6){ok=false;break;}
            for(int k=0;k<a;k++)if(pivot(red(c,sub(z[a],z[k])))==6){ok=false;break;}
            if(!ok)break;
        }
        if(ok&&palette(c,i,w,j+1,p,z))return true;
    }
    return false;
}
bool dfs(const B& b,int i,const P&p,const vector<V>&z){
    nodes++;
    if(i==11){
        cerr<<"SURVIVOR rank "<<b.size()<<"\n";
        for(auto&v:b){for(auto x:v)cerr<<x<<" ";cerr<<"\n";}
        for(auto&v:z){for(auto x:v)cerr<<x<<" ";cerr<<"\n";}
        return true;
    }
    for(int w=0;w<3;w++){
        bool ok=true;for(auto&v:z)if(pivot(red(b,sub(Z[i][w],v)))==6){ok=false;break;}
        if(ok&&palette(b,i,w,0,p,z))return true;
    }
    return false;
}
// Enumerate all three-block covers of six distinct C-(binary) base types.
vector<B> covers(int col){
    vector<V> f;for(int b=0;b<2;b++)for(int c=0;c<3;c++)f.push_back(sub(c?unit(c+1):V{},b?unit(col):V{}));
    vector<V> w={V{},unit(4),unit(5)},forbid;
    for(int i=0;i<6;i++)for(int j=0;j<i;j++)forbid.push_back(sub(f[i],f[j]));
    for(int i=0;i<3;i++)for(int j=0;j<i;j++)forbid.push_back(sub(w[i],w[j]));
    set<B> out;array<V,6> v;
    for(int m=0;m<729;m++){
        int r=m;for(int i=0;i<6;i++){v[i]=vadd(f[i],w[r%3]);r/=3;}
        function<void(int,B,vector<V>)> part=[&](int i,B b,vector<V> reps){
            if(i==6){if(reps.size()==3){for(auto& x:forbid)if(pivot(red(b,x))==6)return;out.insert(b);}return;}
            if(reps.size()+6-i<3)return;
            for(auto& x:reps)part(i+1,add(b,sub(v[i],x)),reps);
            if(reps.size()<3){reps.push_back(v[i]);part(i+1,b,reps);}
        };part(0,{},{});
    }
    return vector<B>(out.begin(),out.end());
}
int main(){
    // Parameters a,b,c,d,u,v. Missing pattern 000. Doubled coordinates.
    for(int a=0;a<2;a++)for(int b=0;b<2;b++)for(int c=0;c<3;c++){
        if(!a&&!b&&!c)continue;
        V A=a?unit(0):V{},Bv=b?unit(1):V{},C=c?unit(c+1):V{};
        X.push_back({sub(vadd(A,Bv),C),vadd(sub(A,Bv),C),vadd(sub(Bv,A),C),sub(sub(V{},vadd(A,Bv)),C)});
    }
    set<V> forb;
    for(int i=0;i<11;i++)for(int j=0;j<i;j++)for(int k=0;k<4;k++)forb.insert(norm(sub(X[i][k],X[j][k])));
    forb.insert(unit(4));forb.insert(unit(5));forb.insert(norm(sub(unit(4),unit(5))));
    F.assign(forb.begin(),forb.end());
    for(int i=0;i<11;i++)for(int w=0;w<3;w++){
        V W=w?unit(w+3):V{};
        Z[i][w]=sub(twice(W),X[i][0]);
        for(int j=0;j<4;j++)Y[i][w][j]=vadd(Z[i][w],X[i][j]);
    }
    auto L=covers(1),R=covers(0);cout<<"cover flats "<<L.size()<<" "<<R.size()<<endl;
    set<B> visited,eligible;
    for(auto&b:L)for(auto&c:R){
        B d=b;for(auto&v:c)d=add(d,v);
        if(d.size()==6||!visited.insert(d).second)continue;
        if(valid(d))eligible.insert(d);
    }
    cout<<"joins distinct "<<visited.size()<<" eligible "<<eligible.size()<<endl;
    map<int,long long> ct;
    for(auto& b:eligible){
        if(dfs(b,0,{},{})){cerr<<"flat "<<flats<<"\n";return 1;}
        ct[b.size()]++;flats++;
    }
    cout<<"EXCLUDED "<<flats<<" flats, "<<nodes<<" DFS nodes\n";
    for(auto [k,v]:ct)cout<<k<<" "<<v<<"\n";
    if(L.size()!=2052||R.size()!=2052||visited.size()!=115915||flats!=18648||nodes!=877548)return 2;
}
