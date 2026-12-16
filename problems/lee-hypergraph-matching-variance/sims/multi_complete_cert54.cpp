// Exact upper concave hull and max-plus prefix bound, rational arithmetic.
// Compile: g++ -O3 -std=c++17 multi_complete_cert54.cpp -o /tmp/multi_complete_cert54
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=int64_t;using V=vector<I>;
I ceildiv(I a,I b){assert(a>=0&&b>0);return a/b+(a%b!=0);}
struct Seg{int len;I gain;};
bool greater_slope(const Seg&a,const Seg&b){
    return (__int128)a.gain*b.len>(__int128)b.gain*a.len;
}
// Upper concave hull: adjacent slopes strictly decrease.
vector<Seg> hull(const V&v){
    vector<int> h;
    for(int j=0;j<(int)v.size();++j){
        while(h.size()>=2){
            int a=h[h.size()-2],b=h.back();
            if((__int128)(v[b]-v[a])*(j-b)>(__int128)(v[j]-v[b])*(b-a))
                break;
            h.pop_back();
        }
        h.push_back(j);
    }
    vector<Seg> s;
    for(int i=1;i<(int)h.size();++i){
        I d=v[h[i]]-v[h[i-1]];
        if(d<=0)break; // budget is an upper bound, not an equality
        s.push_back({h[i]-h[i-1],d});
    }
    return s;
}
int main(){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    int n,nw;I Q;cin>>n>>Q>>nw;assert(n>0&&Q==1000000000);
    vector<vector<int>> caps(nw);for(auto &cs:caps){int j;cin>>j;cs.resize(j);for(auto &c:cs)cin>>c;}
    vector<int> J(n);vector<vector<pair<int,vector<int>>>> rows(n);vector<V> q(n);
    for(int i=0;i<n;++i){int R;cin>>J[i]>>R;rows[i].resize(R);for(auto &row:rows[i]){int k;cin>>row.first>>k;assert(k<=4);row.second.resize(k);for(int &x:row.second)cin>>x;}q[i].resize(J[i]);for(int j=0;j<J[i];++j)cin>>q[i][j];}
    assert(cin);
    map<vector<int>,V> cache;vector<V> z(n),vals(n),out(n);
    vector<vector<Seg>> segs(n);constexpr I S=1000000000;
    for(int i=0;i<n;++i){z[i]=V(J[i],S);vals[i]=z[i];out[i]=z[i];}
    // Sum of concave envelopes, relaxed to continuous index allocation.
    // Taking positive slopes in descending order gives an upper bound on
    // the maximum over every integer child-bin tuple with total index <= cap.
    auto get=[&](const vector<int>&row)->V&{
        auto it=cache.find(row);
        if(it!=cache.end())return it->second;
        I base=0;vector<Seg> s;
        for(int i:row){
            base+=vals[i][0];
            s.insert(s.end(),segs[i].begin(),segs[i].end());
        }
        sort(s.begin(),s.end(),greater_slope);
        V a={base};
        for(auto p:s){
            for(int j=1;j<=p.len;++j)
                a.push_back(base+ceildiv(p.gain*j,p.len));
            base+=p.gain;
        }
        return cache.emplace(row,move(a)).first->second;
    };
    auto verify=[&](){
        cache.clear();
        for(int i=0;i<n;++i){
            for(int j=0;j<J[i];++j){
                assert(0<z[i][j]&&z[i][j]<=S&&0<=q[i][j]&&q[i][j]<=Q);
                vals[i][j]=ceildiv(q[i][j]*z[i][j],Q);
            }
            segs[i]=hull(vals[i]);
        }
        for(int i=0;i<n;++i){
            fill(out[i].begin(),out[i].end(),0);
            for(auto &row:rows[i]){
                auto &a=get(row.second);auto &cap=caps[row.first];
                for(int j=0;j<(int)cap.size();++j){
                    assert(cap[j]>=0&&j<J[i]);
                    out[i][j]=max(out[i][j],
                      ceildiv(q[i][j]*a[min(cap[j],(int)a.size()-1)],Q));
                }
            }
        }
    };
    for(int iter=0;iter<=100;++iter){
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
            cerr<<iter<<" worst ratio "<<maxNum<<"/"<<maxDen
                <<" type/bin "<<wi<<","<<wj<<" min integer margin "<<minMargin<<"\n";
        if(pass){
            cout<<"PASS rho <= 9995/10000, exact concave-envelope bound. Iteration "
                <<iter<<", minimum margin "<<minMargin<<"\n";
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
