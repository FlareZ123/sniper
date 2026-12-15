import sys
from pathlib import Path
src=Path(sys.argv[1]).read_text()
# Canonical exact individualization/refinement, rather than all degree-class permutations.
start=src.index('W code_shape('); end=src.index('void gen_shapes(',start)
new=r'''W code_shape(int n,const vector<pair<int,int>>& E,vector<vector<int>>* autos=nullptr){
 vector<int> deg(n,0); vector<U> adj(n,0);
 for(auto [u,v]:E){deg[u]++;deg[v]++;adj[u]|=bit(v);adj[v]|=bit(u);}
 vector<vector<int>> part,twins;
 map<int,vector<int>> bydeg;
 for(int u=0;u<n;u++)bydeg[deg[u]].push_back(u);
 for(auto& [d,c]:bydeg)part.push_back(c);
 for(int u=0;u<n;u++){
   bool placed=false;
   for(auto& c:twins){int v=c[0];if((adj[u]&~bit(v))==(adj[v]&~bit(u))){c.push_back(u);placed=true;break;}}
   if(!placed)twins.push_back({u});
 }
 vector<int> tc(n);for(int i=0;i<(int)twins.size();i++)for(int u:twins[i])tc[u]=i;
 if(autos){
   vector<int> id(n);iota(id.begin(),id.end(),0);autos->push_back(id);
   for(const auto& c:twins)for(int j=1;j<(int)c.size();j++){
     auto z=id;swap(z[c[j-1]],z[c[j]]);autos->push_back(z);
   }
 }
 int idx[14][14]{};int m=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)idx[u][v]=idx[v][u]=m++;
 W best=~W(0);vector<int> bestOrder;
 function<void(vector<vector<int>>)> rec=[&](vector<vector<int>> q){
   while(true){
     vector<U> masks;for(auto& cell:q){U mask=0;for(int v:cell)mask|=bit(v);masks.push_back(mask);}
     vector<vector<int>> finer;
     for(auto& cell:q){
       map<vector<int>,vector<int>> sig;
       for(int v:cell){vector<int> a;for(U mask:masks)a.push_back(pc(adj[v]&mask));sig[a].push_back(v);}
       for(auto& [key,group]:sig)finer.push_back(move(group));
     }
     if(finer.size()==q.size())break;
     q=move(finer);
   }
   int c=-1;
   for(int i=0;i<(int)q.size();i++)if(q[i].size()>1&&(c<0||q[i].size()<q[c].size()))c=i;
   if(c<0){
     vector<int> p,inv(n);for(auto& cell:q)p.push_back(cell[0]);
     for(int i=0;i<n;i++)inv[p[i]]=i;
     W k=0;for(auto [u,v]:E)k|=wb(idx[inv[u]][inv[v]]);
     if(k<best){best=k;bestOrder=p;}
     else if(autos&&k==best){vector<int> a(n);for(int i=0;i<n;i++)a[bestOrder[i]]=p[i];autos->push_back(move(a));}
     return;
   }
   U seen=0;
   for(int v:q[c]){
     if(seen&bit(tc[v]))continue;
     seen|=bit(tc[v]);
     auto q2=q;auto& cell=q2[c];cell.erase(find(cell.begin(),cell.end(),v));
     q2.insert(q2.begin()+c,vector<int>{v});rec(move(q2));
   }
 };
 rec(move(part));return best;
}
'''
src=src[:start]+new+src[end:]
# Shape extension skip equivalent single-vertex attachments under actual automorphisms.
src=src.replace('for(U m=1;m<bit(n-1);m++){\n       int rho=', '''for(U m=1;m<bit(n-1);m++){
       bool canonical=true;
       for(const auto& perm:old.autos){U w=0;for(U z=m;z;z&=z-1)w|=bit(perm[lb(z)]);if(w<m){canonical=false;break;}}
       if(!canonical)continue;
       int rho=''')
src=src.replace('code_shape(n,F,&s.autos);','assert(code_shape(n,F,&s.autos)==key);')
src=src.replace('   }\n }\n}\nstruct Template','   }\n   cerr<<"SHAPES "<<n<<" "<<shapes[n].size()<<"\\n";\n }\n}\nstruct Template',1)
# Necessary local ear-to-far constraints; all paths of length four from a hub to far vertices use only marked edges and own connector.
# For a far pair, any length-five witness cannot use hubs and cannot enter a new connector.
insert=r'''
bool early_far(const State& st,U newfar){
 for(U q=newfar;q;q&=q-1){int u=lb(q);
   if(!st.g.path(hx,u,4)||!st.g.path(hy,u,4))return false;
   for(U z=st.far&~bit(u);z;z&=z-1){int v=lb(z);if(!(st.g.e[u]&bit(v))&&!st.g.path(u,v,5))return false;}
 }
 return true;
}
'''
src=src.replace('void neutral(const State& st,int start){',insert+'void neutral(const State& st,int start){')
src=src.replace('   neutral(q,i+(len==3));','   if(!early_far(q,q.far&~st.far))continue;\n   neutral(q,i+(len==3));')
src=src.replace(' if(activePhase)positive(q,Key{},true);',''' // Midpoint-to-B requires a literal three-path from at least one hub; later
 // connectors cannot help in a three-path ending at this B vertex.
 for(int i=0;i<sh.n;i++)if(!(tp.far&bit(i))&&!q.g.path(hx,z+i,3)&&!q.g.path(hy,z+i,3))return;
 if(!early_far(q,q.far&~st.far))return;
 if(activePhase)positive(q,Key{},true);''')
src=src.replace('   if(ok)eligible|=bit(u);','   if(ok&&st.g.path(hx,u,3)&&st.g.path(hy,u,3))eligible|=bit(u);')
# Ignore symmetric far subsets under actual automorphisms.
src=src.replace('     int f=pc(z),b=j-f;if(f>FAR||!b)continue;','''     int f=pc(z),b=j-f;if(f>FAR||!b)continue;
     bool canon=true;
     for(auto& perm:sh.autos){U v=0;for(U w=z;w;w&=w-1)v|=bit(perm[lb(w)]);if(v<z){canon=false;break;}}
     if(!canon)continue;''')
# Symmetry within marked groups. The component containing mark 0 is fixed;
# only its automorphisms fixing 0 are applied, preserving the existing hue convention.
src=src.replace('void processM(int am,const vector<pair<int,int>>& E){','''vector<pair<int,const Shape*>> Mparts;
bool canonical_mark_labels(){
 U prev=0;const Shape* prevShape=nullptr;bool prevFixed=false;
 for(auto [offset,sh]:Mparts){
   U mask=bit(sh->n)-1, l=(L>>offset)&mask,h=(hue>>offset)&mask;
   U code=(l<<sh->n)|h;
   for(auto& perm:sh->autos){
     if(offset==0&&perm[0]!=0)continue;
     U pl=0,ph=0;
     for(int i=0;i<sh->n;i++){if(l&bit(i))pl|=bit(perm[i]);if(h&bit(i))ph|=bit(perm[i]);}
     if(((pl<<sh->n)|ph)<code)return false;
   }
   if(prevShape==sh&&!prevFixed&&code<prev)return false;
   prev=code;prevShape=sh;prevFixed=(offset==0);
 }
 return true;
}
void processM(int am,const vector<pair<int,int>>& E){''')
# isolate ordering already chosen color-one first: canonical_mark_labels sorts increasing code, conflict! Do not sort isolates.
src=src.replace('if(prevShape==sh&&!prevFixed&&code<prev)return false;','if(sh->n>1&&prevShape==sh&&!prevFixed&&code<prev)return false;')
src=src.replace('       if(!ok)continue;\n       if(SINGLE){bool cross=', '       if(!ok||!canonical_mark_labels())continue;\n       if(SINGLE){bool cross=')
src=src.replace('   mark_rec(a0+s->n,E,i,mincost+w,iso+(s->n==1),rank+s->e-s->n+1);E.resize(old);','   Mparts.push_back({a0,s});mark_rec(a0+s->n,E,i,mincost+w,iso+(s->n==1),rank+s->e-s->n+1);Mparts.pop_back();E.resize(old);')
# Progress logs after each 100 mark graphs; mark colors/positive counts are diagnostic only.
src=src.replace(' stats.mark++;\n for(L=', ' stats.mark++;\n if(stats.mark%100==0)cerr<<"MARK "<<stats.mark<<" colors "<<stats.colors<<" pos "<<stats.pos<<" complete "<<stats.complete<<"\\n";\n for(L=')
src=src.replace(' vector<pair<int,int>> E;\n mark_rec(0,E,0,0);',' cerr<<"TEMPLATES "<<T.size()<<" MTYPES "<<Mtypes.size()<<"\\n";\n vector<pair<int,int>> E;\n mark_rec(0,E,0,0);')
# Index templates by remaining cost/far resources. The original loop traversed all
# templates at every recursion node, including nodes with zero budget.
src=src.replace('vector<Template> T;','vector<Template> T; vector<int> Tchoices[10][3][2];')
src=src.replace(' for(int ti=0;ti<(int)T.size();ti++){\n   const auto& tp=T[ti];', ' for(int ti:Tchoices[rem][FAR-pc(st.far)][missing>=0]){\n   const auto& tp=T[ti];')
src=src.replace(' cerr<<"TEMPLATES "<<T.size()<<" MTYPES "<<Mtypes.size()<<"\\n";', ' for(int i=0;i<(int)T.size();i++)for(int b=T[i].s;b<=BUD;b++)for(int f=pc(T[i].far);f<=FAR;f++){Tchoices[b][f][0].push_back(i);if(T[i].eta)Tchoices[b][f][1].push_back(i);}\n cerr<<"TEMPLATES "<<T.size()<<" MTYPES "<<Mtypes.size()<<"\\n";')
src=src.replace('   if(!early_far(q,q.far&~st.far))continue;', '   if(len>=4 && ((!q.g.path(hx,z,3)&&!q.g.path(hy,z,3))||(!q.g.path(hx,z+len-2,3)&&!q.g.path(hy,z+len-2,3))))continue;\n   if(!early_far(q,q.far&~st.far))continue;')
Path(sys.argv[2]).write_text(src)
