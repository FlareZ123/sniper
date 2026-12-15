// Exact labeled pointer growth and reflection census, Agent 55.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
struct Profile { vector<int>d,p,q; };
static Profile profile(int root,const vector<int>& C,const vector<int>& S,int n) {
    Profile P{vector<int>(n+1,-1),vector<int>(n+1),vector<int>(n+1)};
    struct Item{int root,d,p,q;};
    vector<Item> todo{{root,0,0,0}};
    int seen=0;
    while(!todo.empty()){
        auto [r,d,p,q]=todo.back();todo.pop_back();
        int len=0; for(int x=r;x;x=S[x])++len;
        int j=0;
        for(int x=r;x;x=S[x],++j){
            assert(x<=n&&P.d[x]==-1); ++seen;
            P.d[x]=d;P.p[x]=p+j;P.q[x]=q+len-1-j;
            if(C[x])todo.push_back({C[x],d+1,p+j,q+len-1-j});
        }
    }
    assert(seen==n);
    return P;
}
static string word(int root,const vector<int>& C,const vector<int>& S,int n){
    string w;w.reserve(2*n);
    vector<int> st;st.reserve(n);
    int x=root,seen=0;
    while(x||!st.empty()){
        if(x){w.push_back('(');++seen;assert(seen<=n);st.push_back(x);x=C[x];}
        else {x=st.back();st.pop_back();w.push_back(')');x=S[x];}
    }
    assert(seen==n&&int(w.size())==2*n);return w;
}
static string W(const string&w,int l,int r){
    if(l==r)return "";
    assert(w[l]=='(');
    int bal=1,i=l+1;
    while(bal){assert(i<r);bal+=(w[i]=='('?1:-1);++i;}
    return W(w,l+1,i-1)+"("+W(w,i,r)+")";
}
static bool sym(const string&w){
    for(size_t i=0;i<w.size()/2;++i)if(w[i]==w[w.size()-1-i])return false;
    return true;
}
static int phase(int n,int x){return ((x==1?n:n-x)%6+6)%6;}
int main(int argc,char**argv){
    int N=argc>1?atoi(argv[1]):60000; assert(N>=512);
    vector<int>C(N+2),S(N+2),nc(N+2),ns(N+2),bottom(N+2);
    int root=0,leaf_first=0,phase_pass=0,sum_pass=0,joint_pass=0;
    vector<int> returns,sum_candidates,joint_candidates;
    string rec="";
    Profile prev{vector<int>(1),vector<int>(1),vector<int>(1)};
    for(int n=1;n<=N;++n){
        int old=n-1;
        fill(ns.begin(),ns.begin()+n+1,0);
        for(int x=1;x<=old;++x)if(C[x]){
            assert(ns[C[x]]==0);ns[C[x]]=x;
        }
        bottom[0]=0;
        for(int x=1;x<=old;++x)if(!C[x])
            for(int y=x;y;y=ns[y])bottom[y]=x;
        for(int x=1;x<=old;++x)nc[x]=bottom[S[x]];
        int nr=old?bottom[root]:n;
        if(old){assert(ns[root]==0);ns[root]=n;}
        nc[n]=ns[n]=0;
        root=nr;C.swap(nc);S.swap(ns);
        if(n<=512){
            rec=W(rec,0,int(rec.size()))+"()";
            assert(word(root,C,S,n)==rec);
            auto P=profile(root,C,S,n);
            for(int x=1;x<=old;++x){
                assert(P.d[x]==prev.p[x]);
                assert(P.q[x]==prev.d[x]+1);
            }
            assert(P.d[n]==0&&P.q[n]==0);
            prev=move(P);
        }
        if(C[root])continue;
        ++leaf_first;
        auto w=word(root,C,S,n);
        if(sym(w))returns.push_back(n);
        if(n%3==0)continue;
        ++phase_pass;
        auto P=profile(root,C,S,n);
        int64_t ps=0,qs=0;
        for(int x=1;x<=n;++x){ps+=P.p[x];qs+=P.q[x];}
        if(ps!=qs)continue;
        ++sum_pass;sum_candidates.push_back(n);
        vector<array<int,3>> a,b;
        a.reserve(n);b.reserve(n);
        for(int x=1;x<=n;++x){
            int j=phase(n,x);
            a.push_back({P.d[x],j,P.p[x]});
            b.push_back({P.d[x],(2-j+6)%6,P.q[x]});
        }
        sort(a.begin(),a.end());sort(b.begin(),b.end());
        if(a==b){++joint_pass;joint_candidates.push_back(n);}
    }
    cout<<"N="<<N<<" leaf_first="<<leaf_first<<" phase_pass="<<phase_pass
        <<" sum_pass="<<sum_pass<<" joint_pass="<<joint_pass<<"\n";
    cout<<"sum candidates:";for(int x:sum_candidates)cout<<" "<<x;cout<<"\n";
    cout<<"joint candidates:";for(int x:joint_candidates)cout<<" "<<x;cout<<"\n";
    cout<<"returns:";for(int x:returns)cout<<" "<<x;cout<<"\n";
    assert((returns==vector<int>{1,2,4}));
    if(N==60000){
        assert(leaf_first==14953&&phase_pass==10034);
        assert(sum_pass==3&&joint_pass==3);
        assert(sum_candidates==returns&&joint_candidates==returns);
    }
}
