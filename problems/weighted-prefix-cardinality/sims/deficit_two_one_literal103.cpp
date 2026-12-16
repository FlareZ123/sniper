// Exact finite high-word extension checker. Input: S j target n low_words...
// A positive target is the high contribution needed to make H_j[S] negative.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXID=2048;
int wordid(string const&s){int r=1;for(char c:s)r=2*r+(c=='a');return r;}
string decode(int x){string s;while(x>1){s+=((x&1)?'a':'b');x>>=1;}reverse(s.begin(),s.end());return s;}
int cmp(string const&a,string const&b){if(a.size()<=b.size()&&b.compare(0,a.size(),a)==0)return wordid(b.substr(a.size()));if(b.size()<=a.size()&&a.compare(0,b.size(),b)==0)return wordid(a.substr(b.size()));return 0;}
struct Word{string s;int a,b,core;};vector<Word> words;
int tr[MAXID][MAXID]; // row literal residual, col word sentinel
int pow3(int k){int x=1;while(k-->0)x*=3;return x;}
int g(int r,int k){if(k<0)return 0;if(r==0)return pow3(k);return g(r,k-1)+g(r-1,k);}
int coeff(int a,int j,int k){return a<j?g(j-a,k):(1<<(a-j))*g(0,k-(a-j));}
struct State{vector<int> selected,reach;};
bool add(State const&st,int w,State&out){
    out=st;array<unsigned char,MAXID> seen{};for(int u:st.reach)seen[u]=1;
    auto push=[&](int v){if(v&&!seen[v]){seen[v]=1;out.reach.push_back(v);}return v!=1;};
    for(int u:st.selected)if(!push(tr[u][w]))return false;
    for(int u:st.reach)if(!push(tr[u][w]))return false;
    out.selected.push_back(w);
    for(size_t p=st.reach.size();p<out.reach.size();++p){int u=out.reach[p];for(int v:out.selected)if(!push(tr[u][v]))return false;}
    return true;
}
struct Candidate{int w,weight,core;State state;};
vector<Candidate> C;vector<vector<signed char>> edge;long long calls=0,pairs=0,group_pass=0,color_pass=0,dfs_pass=0;vector<int> witness;
int group_bound(vector<int>const&v){array<int,MAXID> best{};int sum=0;for(int u:v){auto const&c=C[u];int x=max(0,c.weight-best[c.core]);best[c.core]+=x;sum+=x;}return sum;}
bool compatible(int u,int v){
    if(u==v||C[u].core==C[v].core)return false;
    if(edge[u][v]<0){++pairs;State st;edge[u][v]=edge[v][u]=add(C[u].state,C[v].w,st)?1:0;}
    return edge[u][v]!=0;
}
int color_bound(vector<int> const&v){vector<vector<int>> colors;vector<int> maxw;for(int u:v){size_t k=0;for(;k<colors.size();++k){bool ok=true;for(int w:colors[k])if(compatible(u,w)){ok=false;break;}if(ok)break;}if(k==colors.size()){colors.push_back({});maxw.push_back(0);}colors[k].push_back(u);maxw[k]=max(maxw[k],C[u].weight);}return accumulate(maxw.begin(),maxw.end(),0);}
bool search(State const&st,vector<int> v,int target){
    ++calls;
    if(target<=0){witness=st.selected;return true;}
    if(v.empty()||group_bound(v)<target||color_bound(v)<target)return false;
    // Exhaustively branch on the largest remaining weight (ties deterministic).
    while(!v.empty()){
        if(group_bound(v)<target||color_bound(v)<target)return false;
        int u=v.front();v.erase(v.begin());
        State next;if(!add(st,C[u].w,next))continue;
        vector<int> vv;for(int w:v)if(compatible(u,w))vv.push_back(w);
        if(search(next,move(vv),target-C[u].weight))return true;
    }
    return false;
}
int main(int argc,char**argv){
    vector<string> d(MAXID);for(int u=1;u<MAXID;++u)d[u]=decode(u);
    for(int u=2;u<MAXID;++u){int a=count(d[u].begin(),d[u].end(),'a'),b=(int)d[u].size()-a;
        // All potential high words; tr also needed for arbitrary literal low words.
        if(a>=1&&a<=3&&b>=2&&b<=7){auto l=d[u].find('b'),r=d[u].rfind('b');words.push_back({d[u],a,b,wordid(d[u].substr(l,r-l+1))});}
        if(a<=3&&b<=7)for(int v=2;v<MAXID;++v)tr[v][u]=cmp(d[v],d[u]);
    }
    if(argc>1&&string(argv[1])=="low"){
        int c,L,m;array<int,6> p;long long cases=0;
        while(cin>>c>>L>>m>>p[0]>>p[1]>>p[2]>>p[3]>>p[4]>>p[5]){
            State base,tmp;int a=wordid("a"),mark=wordid(string(L,'a')+"b"+string(c-L,'a'));
            if(!add(base,a,tmp)){return 4;}base=move(tmp);
            bool ok=add(base,mark,tmp);if(ok)base=move(tmp);
            if(ok&&m){ok=add(base,wordid(string(m,'b')),tmp);if(ok)base=move(tmp);}
            if(!ok){cout<<"END "<<++cases<<" 0\n";continue;}
            vector<vector<int>> groups(MAXID);vector<int> coord(MAXID,-1);
            for(auto const&w:words){if(w.b>3)continue;int i=(w.b-2)*3+w.a-1;if(!p[i])continue;int u=wordid(w.s);if(add(base,u,tmp)){groups[w.core].push_back(u);coord[u]=i;}}
            groups.erase(remove_if(groups.begin(),groups.end(),[](auto const&g){return g.empty();}),groups.end());
            sort(groups.begin(),groups.end(),[&](auto const&a,auto const&b){if(coord[a[0]]/3!=coord[b[0]]/3)return coord[a[0]]/3<coord[b[0]]/3;return a.size()<b.size();});
            vector<array<int,6>> rem(groups.size()+1);
            for(int k=(int)groups.size()-1;k>=0;--k){rem[k]=rem[k+1];array<int,6> seen{};for(int u:groups[k])seen[coord[u]]=1;for(int i=0;i<6;++i)rem[k][i]+=seen[i];}
            long long emitted=0;
            auto dfs=[&](auto&&self,int k,State const&st)->void{
                for(int i=0;i<6;++i)if(p[i]>rem[k][i])return;
                if(accumulate(p.begin(),p.end(),0)==0){cout<<"LOW";for(int u:st.selected)cout<<" "<<d[u];cout<<"\n";++emitted;return;}
                if(k==(int)groups.size())return;
                for(int u:groups[k]){int i=coord[u];State next;if(p[i]&&add(st,u,next)){--p[i];self(self,k+1,next);++p[i];}}
                self(self,k+1,st);
            };
            dfs(dfs,0,base);cout<<"END "<<++cases<<" "<<emitted<<"\n";
        }
        return 0;
    }
    int S,j,target,n;long long tested=0;
    while(cin>>S>>j>>target>>n){
        assert(4<=S&&S<=7&&(j==2||j==3));State base,tmp;vector<string> low;
        for(int i=0;i<n;++i){string s;cin>>s;low.push_back(s);int w=wordid(s);assert(w>1&&w<MAXID);if(!add(base,w,tmp)){cerr<<"unexpected non-UD low code\n";return 3;}base=move(tmp);}
        ++tested;C.clear();witness.clear();
        if(target<=0){witness=base.selected;}
        else{
            for(auto const&w:words){if(w.b<4||w.b>S)continue;int weight=coeff(w.a,j,S-w.b);if(!weight)continue;int u=wordid(w.s);State st;if(add(base,u,st))C.push_back({u,weight,w.core,move(st)});}
            sort(C.begin(),C.end(),[](auto const&a,auto const&b){if(a.weight!=b.weight)return a.weight>b.weight;return a.w<b.w;});
            vector<int> v(C.size());iota(v.begin(),v.end(),0);
            if(group_bound(v)<target){++group_pass;}
            else{
                edge.assign(C.size(),vector<signed char>(C.size(),-1));
                if(color_bound(v)<target)++color_pass;
                else if(!search(base,v,target))++dfs_pass;
            }
        }
        if(witness.empty())cout<<"PASS "<<tested<<" "<<C.size()<<" "<<group_pass<<" "<<color_pass<<" "<<dfs_pass<<" "<<pairs<<" "<<calls<<"\n";
        else{cout<<"WIT "<<tested;for(int u:witness)cout<<" "<<d[u];cout<<"\n";}
    }
}
