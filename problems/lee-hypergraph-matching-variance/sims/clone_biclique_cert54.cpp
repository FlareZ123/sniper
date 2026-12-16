// Exact integer search AND exhaustive certificate verification. No floating point.
// Compile: g++ -O3 -std=c++17 clone_biclique_cert54.cpp -o /tmp/clone_double_cert54
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=int64_t;using V=vector<I>;
I ceildiv(I a,I b){assert(a>=0&&b>0);return a/b+(a%b!=0);}
int main(){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    int n;I Q;cin>>n>>Q;assert(n>0&&Q==1000000000);
    vector<int> J(n);vector<vector<vector<int>>> rows(n);
    vector<V> q(n);vector<vector<int>> cap(n);
    for(int i=0;i<n;++i){
        int R;cin>>J[i]>>R;rows[i].resize(R);
        for(auto &row:rows[i]){
            int k;cin>>k;assert(k<=4);row.resize(k);
            for(int &x:row)cin>>x;
        }
        q[i].resize(J[i]);cap[i].resize(J[i]);
        for(int j=0;j<J[i];++j)cin>>q[i][j]>>cap[i][j];
    }
    map<vector<int>,V> cache;function<V&(vector<int>)> get;
    vector<V> z(n),vals(n),out(n);constexpr I S=1000000000;
    for(int i=0;i<n;++i){z[i]=V(J[i],S);vals[i]=z[i];out[i]=z[i];}
    get=[&](vector<int> row)->V&{
        auto it=cache.find(row);
        if(it!=cache.end())return it->second;
        V a;
        if(row.empty())a={0};
        else {
            int v=row.back();row.pop_back();V &x=get(row);
            a=V(x.size()+vals[v].size()-1,-1);
            for(int i=0;i<(int)x.size();++i)
                for(int j=0;j<(int)vals[v].size();++j)
                    a[i+j]=max(a[i+j],x[i]+vals[v][j]);
            row.push_back(v);
        }
        return cache.emplace(row,move(a)).first->second;
    };
    auto verify=[&](){
        cache.clear();
        for(int i=0;i<n;++i)for(int j=0;j<J[i];++j){
            assert(0<z[i][j]&&z[i][j]<=S&&0<=q[i][j]&&q[i][j]<=Q);
            vals[i][j]=ceildiv(q[i][j]*z[i][j],Q);
        }
        for(int i=0;i<n;++i){
            fill(out[i].begin(),out[i].end(),0);
            for(auto &row:rows[i]){
                auto &a=get(row);V mx=a;
                for(int j=1;j<(int)a.size();++j)mx[j]=max(mx[j],mx[j-1]);
                for(int j=0;j<J[i];++j){
                    assert(cap[i][j]>=0);
                    out[i][j]=max(out[i][j],ceildiv(q[i][j]*mx[min(cap[i][j],(int)mx.size()-1)],Q));
                }
            }
        }
    };
    for(int iter=0;iter<=200;++iter){
        verify();
        I minMargin=INT64_MAX;int wi=0,wj=0;I maxNum=0,maxDen=1;
        bool pass=true;
        for(int i=0;i<n;++i)for(int j=0;j<J[i];++j){
            I a=out[i][j],b=z[i][j],margin=9995*b-10000*a;
            if(margin<minMargin)minMargin=margin;
            if(margin<0)pass=false;
            if((__int128)a*maxDen>(__int128)maxNum*b)maxNum=a,maxDen=b,wi=i,wj=j;
        }
        if(iter%10==0||pass)
            cerr<<iter<<" worst ratio "<<maxNum<<"/"<<maxDen<<" type/bin "<<wi<<","<<wj<<" min integer margin "<<minMargin<<"\n";
        if(pass){
            cout<<"PASS rho <= 9995/10000, exact exhaustive DP. Iteration "<<iter<<", minimum margin "<<minMargin<<"\n";
            return 0;
        }
        I scale=0;
        for(int i=0;i<n;++i)for(int j=0;j<J[i];++j)
            scale=max(scale,z[i][j]+out[i][j]);
        for(int i=0;i<n;++i)for(int j=0;j<J[i];++j){
            __int128 num=(__int128)S*(z[i][j]+out[i][j]);
            z[i][j]=(I)((num+scale-1)/scale);
        }
    }
    cout<<"NO CERTIFICATE\n";return 1;
}
