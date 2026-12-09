// Independent STS(15) Pasch quotient: alternating cycles on point pairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <deque>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <string>
#include <vector>
using namespace std;
using T = array<int,3>;
using Q = array<array<int,15>,15>;
using Code = string;
Q table(const set<T>& b) {
    assert(b.size()==35);
    Q q;
    for(int i=0;i<15;i++) {q[i].fill(-1); q[i][i]=i;}
    for(auto t:b) {
        assert(0<=t[0] && t[0]<t[1] && t[1]<t[2] && t[2]<15);
        for(int i=0;i<3;i++) {
            int x=t[(i+1)%3],y=t[(i+2)%3];
            assert(q[x][y]==-1 && q[y][x]==-1);
            q[x][y]=q[y][x]=t[i];
        }
    }
    for(auto r:q) for(int x:r) assert(x>=0);
    return q;
}
T tri(int a,int b,int c) {T t={a,b,c};sort(t.begin(),t.end());return t;}
set<T> blocks(const Q& q) {
    set<T>b;
    for(int j=1;j<15;j++)for(int i=0;i<j;i++) if(q[i][j]>j)b.insert({i,j,q[i][j]});
    assert(table(b)==q);return b;
}
Code code(const Q&q) {
    Code s; for(int j=1;j<15;j++)for(int i=0;i<j;i++)s+=char('a'+q[i][j]);return s;
}
// Close a frame in increasing index order, not by inspecting block quadruples.
struct Frame {
    array<int,15> seq{},idx{}; int n=0;
    Frame(){idx.fill(-1);}
    void add(int x){assert(idx[x]<0 && n<15);idx[x]=n;seq[n++]=x;}
    void close(const Q&q){for(int j=1;j<n;j++)for(int i=0;i<j;i++){int x=q[seq[i]][seq[j]];if(idx[x]<0)add(x);}}
};
// Compare full multiplication tables only; branches are all generating frames.
Code canon(const Q&q) {
    Code best(105,'z');
    auto finish=[&](const Frame&f){
        assert(f.n==15);
        Code s; s.reserve(105);
        bool less=false;
        int p=0;
        for(int j=1;j<15;j++)for(int i=0;i<j;i++){
            char ch='a'+f.idx[q[f.seq[i]][f.seq[j]]];
            if(!less && ch>best[p])return;
            if(ch<best[p])less=true;
            s+=ch;p++;
        }
        if(less)best=s;
    };
    for(int a=0;a<15;a++)for(int b=0;b<15;b++)if(a!=b){
        Frame f;f.add(a);f.add(b);f.add(q[a][b]);
        for(int c=0;c<15;c++)if(f.idx[c]<0){
            Frame g=f;g.add(c);g.close(q);
            if(g.n==15)finish(g);
            else {assert(g.n==7);for(int d=0;d<15;d++)if(g.idx[d]<0){Frame h=g;h.add(d);h.close(q);finish(h);}}
        }
    }
    assert(best[0]!='z');return best;
}
Q decode(const Code& s) {
    assert(s.size()==105);Q q;int t=0;for(int i=0;i<15;i++)q[i][i]=i;
    for(int j=1;j<15;j++)for(int i=0;i<j;i++)q[i][j]=q[j][i]=s[t++]-'a';
    assert(table(blocks(q))==q);return q;
}
// Two disjoint perfect matchings on the 12 points outside {a,b,a*b}.
// A 4-cycle x--a--y--b--z--a--w--b--x gives a unique switch.
map<set<T>,set<T>> trades(const Q&q) {
    map<set<T>,set<T>> out;
    for(int a=0;a<15;a++)for(int b=a+1;b<15;b++){
        int c=q[a][b];
        for(int x=0;x<15;x++)if(x!=a&&x!=b&&x!=c){
            int y=q[a][x],z=q[b][y],w=q[a][z];
            if(q[b][w]!=x)continue;
            set<int> pts={a,b,x,y,z,w};assert(pts.size()==6);
            set<T> old={tri(a,x,y),tri(b,y,z),tri(a,z,w),tri(b,w,x)};
            set<T> nw={tri(b,x,y),tri(a,y,z),tri(b,z,w),tri(a,w,x)};
            assert(old.size()==4&&nw.size()==4);
            auto [it,inserted]=out.emplace(old,nw);assert(inserted||it->second==nw);
        }
    }
    return out;
}
Q projective(){set<T>b;for(int x=1;x<=15;x++)for(int y=x+1;y<=15;y++)b.insert(tri(x-1,y-1,(x^y)-1));return table(b);}
Q bose(){set<T>b;auto p=[](int x,int i){return 3*x+i;};for(int x=0;x<5;x++)b.insert(tri(p(x,0),p(x,1),p(x,2)));for(int x=0;x<5;x++)for(int y=x+1;y<5;y++)for(int i=0;i<3;i++)b.insert(tri(p(x,i),p(y,i),p((3*(x+y))%5,(i+1)%3)));return table(b);}
int main(){
    vector<Code> v;map<Code,int> ids;vector<map<int,int>> adj;vector<int> pasch;
    auto insert=[&](Code s){auto [it,new_]=ids.emplace(s,v.size());if(new_)v.push_back(s);return it->second;};
    insert(canon(projective()));insert(canon(bose()));
    assert(v.size()==2);
    for(size_t i=0;i<v.size();i++){
        auto q=decode(v[i]);auto b=blocks(q);auto tr=trades(q);map<int,int> row;
        for(auto&[old,nw]:tr){auto d=b;for(T t:old)assert(d.erase(t)==1);for(T t:nw)assert(d.insert(t).second);int j=insert(canon(table(d)));row[j]++;}
        adj.push_back(row);pasch.push_back(tr.size());
        cerr<<"processed "<<i+1<<" / "<<v.size()<<"\r";
    }
    cerr<<"\n";assert(v.size()==80);assert(pasch[0]==105&&pasch[1]==0);
    int edges=0,total=0,self=0;vector<int> ecc(80);map<int,int> histogram;vector<pair<int,int>> far;int diam=0;
    for(int i=0;i<80;i++){
        total+=pasch[i]; if(adj[i].count(i))self+=adj[i].at(i);
        for(auto [j,k]:adj[i])if(i!=j){assert(adj[j].count(i));if(i<j)edges++;}
        vector<int>d(80,-1);deque<int>q={i};d[i]=0;while(!q.empty()){int u=q.front();q.pop_front();for(auto [j,k]:adj[u])if(d[j]<0){d[j]=d[u]+1;q.push_back(j);}}
        assert(count(d.begin(),d.end(),-1)==(i==1?79:1));ecc[i]=*max_element(d.begin(),d.end());
        for(int j=i+1;j<80;j++)if(d[j]>=0){histogram[d[j]]++;if(d[j]>diam){diam=d[j];far.clear();}if(d[j]==diam)far.push_back({i,j});}
        cout<<i<<' '<<v[i]<<' ';for(auto [j,k]:adj[i])if(i!=j)cout<<j<<',';cout<<'\n';
        cerr<<"row "<<i<<" pasches "<<pasch[i]<<" eccentricity "<<ecc[i]<<"\n";
    }
    cerr<<"classes="<<v.size()<<" edges="<<edges<<" Pasches="<<total<<" self="<<self<<" diameter="<<diam<<"\n";
    for(auto [a,b]:far)cerr<<"diametrical "<<a<<","<<b<<"\n";
    for(auto [d,k]:histogram)cerr<<"distance "<<d<<": "<<k<<"\n";
    assert(edges==258&&diam==11&&far.size()==2);
}
