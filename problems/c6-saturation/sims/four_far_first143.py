import sys
from pathlib import Path
s=Path(sys.argv[1]).read_text()
s=s.replace('int eta,s,rho;U far;','int eta,s,rho;U far,leaf; int fcount()const{return pc(far)+pc(leaf);}')
s=s.replace('U act=0,far=0;','U act=0,far=0,leaf=0; int fcount()const{return pc(far)+pc(leaf);}')
s=s.replace('vector<int> Tchoices[10][3][2];','vector<int> Tchoices[10][2], Fchoices[10][3];')
s=s.replace('st.g.n-5+ell<=NCAP && pc(st.far)<=FAR','st.g.n-5+ell+pc(st.leaf)<=NCAP && st.fcount()<=FAR')
start=s.index(' U eligible=0;\n',s.index('void terminal('));end=s.index('\n}\nvector<tuple<int,int,int>> neutralPairs;',start)
s=s[:start]+r''' if(st.fcount()!=FAR)return;
 for(U q=st.leaf;q;q&=q-1){int u=lb(q);for(U w=st.g.e[u];w;w&=w-1)if(pc(st.g.e[lb(w)])<3)return;}
 stats.complete++;
 Graph g=st.g;
 U allfar=st.far;
 for(U q=L|st.leaf;q;q&=q-1){int u=lb(q),v=g.n++;g.raw(u,v);if(st.leaf&bit(u))allfar|=bit(v);}
 assert(pc(allfar)==FAR);
 int real=g.n;
 if(!SINGLE){if(!p3)add_dummy(g,hx,hy,3);add_dummy(g,hx,hy,4);add_dummy(g,hx,hy,5);}
 for(int u=0;u<real;u++)for(int v=u+1;v<real;v++)
   if(!(g.e[u]&bit(v))&&!g.path(u,v,5))return;
 stats.pathpass++;survivors[{d,p3,p4,p5}]++;
 if(maxprint-->0){
   cout<<"SURVIVOR d="<<d<<" marks="<<a<<" r="<<st.R+st.rsum<<" L="<<L<<" far="<<allfar<<" hue="<<hue<<" p="<<p3<<p4<<p5<<" nP="<<real-5<<" edges:";
   for(int u=0;u<real;u++)for(int v=u+1;v<real;v++)if(g.e[u]&bit(v))cout<<" "<<u<<"-"<<v;
   cout<<"\n";
 }'''+s[end:]
s=s.replace('st.g.n-5+ell+FAR-pc(st.far)','st.g.n-5+ell+pc(st.leaf)')
start=s.index('bool early_far(');end=s.index('void neutral(',start)
s=s[:start]+r'''// No later connector can change the necessary 4-paths from hubs to a far
// vertex or the 5-paths joining far vertices: between old marks such a
// connector costs at least two edges, in addition to the required end distances.
// A far leaf is represented by its B support (subtract its final leaf edge).
bool early_far(const State& st){
 for(U q=st.far;q;q&=q-1){int u=lb(q);
   if(!st.g.path(hx,u,4)||!st.g.path(hy,u,4))return false;
   for(U z=q&(q-1);z;z&=z-1){int v=lb(z);if(!(st.g.e[u]&bit(v))&&!st.g.path(u,v,5))return false;}
   for(U z=st.leaf;z;z&=z-1)if(!st.g.path(u,lb(z),4))return false;
 }
 for(U q=st.leaf;q;q&=q-1){int u=lb(q);
   if(!st.g.path(hx,u,3)||!st.g.path(hy,u,3))return false;
   for(U z=q&(q-1);z;z&=z-1)if(!st.g.path(u,lb(z),3))return false;
 }
 return true;
}
'''+s[end:]
# In ordinary neutral phase use only length-3 links; all far units already assigned.
s=s.replace('if(pc(st.far)+len-3>FAR)continue;','if(len!=3)continue;')
s=s.replace('q.g.n-5+ell+len-1>NCAP','q.g.n-5+ell+pc(q.leaf)+len-1>NCAP')
s=s.replace('   if(!early_far(q,q.far&~st.far))continue;','   if(!early_far(q))continue;')
# far-only neutral recursion; after all f are assigned, normal activation begins.
pos=s.index('bool keyless(')
pos=s.index('\n',pos)+1
s=s[:pos]+r'''void far_neutral(const State&,int);
void far_positive(const State&,Key);
'''+s[pos:]
s=s.replace('void attach(const State& st,int ti,const vector<U>& ports,Key low,bool activePhase,int missing){','void attach(const State& st,int ti,const vector<U>& ports,Key low,bool activePhase,int missing,bool farPhase){')
s=s.replace('if(bool(tp.far&bit(i))!=bool(tp.far&bit(perm[i])))','if(bool(tp.far&bit(i))!=bool(tp.far&bit(perm[i]))||bool(tp.leaf&bit(i))!=bool(tp.leaf&bit(perm[i])))')
s=s.replace('State q=st;q.act=act;q.rsum+=tp.rho;q.ssum+=tp.s;','''// Leaf supports in this connector cannot have internal core-degree-two neighbors.
 for(auto [i,j]:sh.edges){
   if((tp.leaf&bit(i))&&sh.deg[j]+pc(ports[j])<3)return;
   if((tp.leaf&bit(j))&&sh.deg[i]+pc(ports[i])<3)return;
 }
 State q=st;q.act=act;q.rsum+=tp.rho;q.ssum+=tp.s;''')
s=s.replace('q.far|=tp.far<<z;if(q.g.n-5+ell>NCAP||pc(q.far)>FAR)','q.far|=tp.far<<z;q.leaf|=tp.leaf<<z;if(q.g.n-5+ell+pc(q.leaf)>NCAP||q.fcount()>FAR)')
s=s.replace('if(!early_far(q,q.far&~st.far))return;\n if(activePhase)', 'if(farPhase&&!early_far(q))return;\n if(farPhase){far_positive(q,Key{ti,ports});return;}\n if(activePhase)')
s=s.replace('Key low,bool phase,int missing){','Key low,bool phase,int missing,bool farPhase=false){')
s=s.replace('attach(st,ti,ports,low,phase,missing);','attach(st,ti,ports,low,phase,missing,farPhase);')
s=s.replace('ports_rec(st,ti,i+1,rem,ports,low,phase,missing);','ports_rec(st,ti,i+1,rem,ports,low,phase,missing,farPhase);')
s=s.replace('ports_rec(st,ti,i+1,rem-(c-1),ports,low,phase,missing);','ports_rec(st,ti,i+1,rem-(c-1),ports,low,phase,missing,farPhase);')
s=s.replace('for(int ti:Tchoices[rem][FAR-pc(st.far)][missing>=0])','for(int ti:Tchoices[rem][missing>=0])')
s=s.replace('if(tp.s>rem||pc(st.far)+pc(tp.far)>FAR||(!activePhase&&ti<low.ti))','if(tp.s>rem||tp.fcount()!=0||(!activePhase&&ti<low.ti))')
pos=s.index('vector<pair<int,const Shape*>> Mparts;')
s=s[:pos]+r'''void far_neutral(const State& st,int start){
 if(!viable(st))return;
 if(st.fcount()==FAR){positive(st,Key{},true);return;}
 for(int i=start;i<(int)neutralPairs.size();i++){
   auto [u,v,len]=neutralPairs[i];
   if(len==3||st.fcount()+len-3>FAR)continue;
   State q=st;if(!q.d.join(u,v))q.R++;
   if(budget(q)<0||a+q.R+q.rsum>2*BUD||q.g.n-5+ell+pc(q.leaf)+len-1>NCAP)continue;
   if(q.g.path(u,v,6-len))continue;
   int z=q.g.n;q.g.n+=len-1;q.g.raw(u,z);
   for(int j=0;j<len-2;j++)q.g.raw(z+j,z+j+1);
   q.g.raw(z+len-2,v);
   for(int j=1;j<len-2;j++)q.far|=bit(z+j);
   if((!q.g.path(hx,z,3)&&!q.g.path(hy,z,3))||(!q.g.path(hx,z+len-2,3)&&!q.g.path(hy,z+len-2,3)))continue;
   if(!early_far(q))continue;
   far_neutral(q,i);
 }
}
void far_positive(const State& st,Key low){
 if(!viable(st))return;
 if(st.fcount()==FAR){positive(st,Key{},true);return;}
 far_neutral(st,0);
 int rem=budget(st);
 for(int ti:Fchoices[rem][FAR-st.fcount()]){
   const auto& tp=T[ti];if(ti<low.ti)continue;
   vector<U> ports(tp.sh->n);
   ports_rec(st,ti,0,tp.eta,ports,low,false,-1,true);
 }
}
'''+s[pos:]
s=s.replace('       positive(q,Key{},true);','       far_positive(q,Key{});')
# Extend template generation to exact far-leaf labels, with early necessary
# internal neighbor degree lower bounds and symmetry on the joint (Z,leaf) labels.
s=s.replace('       T.push_back({&sh,eta,s,rho,z});',r'''       U bmask=(bit(j)-1)^z;
       for(U lf=bmask;;lf=(lf-1)&bmask){
         if(pc(lf)+f<=FAR){
           bool keep=true;
           for(auto& perm:sh.autos){
             U zz=0,ll=0;for(int i=0;i<j;i++){if(z&bit(i))zz|=bit(perm[i]);if(lf&bit(i))ll|=bit(perm[i]);}
             if(zz==z&&ll<lf){keep=false;break;}
           }
           U nn=0;
           for(auto [u,v]:sh.edges){if(lf&bit(u))nn|=bit(v);if(lf&bit(v))nn|=bit(u);}
           int minextra=0;
           for(U q=nn;q;q&=q-1){int i=lb(q);if(z&bit(i)){if(sh.deg[i]<3)keep=false;}else minextra+=max(0,2-sh.deg[i]);}
           if(keep&&minextra<=eta)T.push_back({&sh,eta,s,rho,z,lf});
         }
         if(!lf)break;
       }''')
start=s.index(' for(int i=0;i<(int)T.size();i++)for(int b=');end=s.index('\n',start)
s=s[:start]+''' for(int i=0;i<(int)T.size();i++)for(int b=T[i].s;b<=BUD;b++){
   int fc=T[i].fcount();if(fc){for(int f=fc;f<=FAR;f++)Fchoices[b][f].push_back(i);}
   else{Tchoices[b][0].push_back(i);if(T[i].eta)Tchoices[b][1].push_back(i);}
 }'''+s[end:]
# Exact cheap resource upper bounds before enumerating port lists.
s=s.replace('void positive(const State&,Key,bool);', 'void positive(const State&,Key,bool);\nbool template_possible(const State& st,const Template& tp){\n int k=tp.sh->n-pc(tp.far)+tp.eta;\n int rmin=max(0,k-st.d.comps);\n int rem=budget(st)-tp.s-(max(st.R+rmin,Z)-max(st.R,Z));\n if(rem<0||a+st.R+rmin+st.rsum+tp.rho>2*BUD)return false;\n if(st.g.n-5+ell+pc(st.leaf)+tp.sh->n+pc(tp.leaf)>NCAP)return false;\n int act=tp.sh->n==1?tp.eta+1:min(2*tp.eta,tp.s-tp.rho);\n int iso=tp.sh->n==1?tp.eta:min(act,tp.s);\n if(pc(allm&~st.act)>act+2*rem)return false;\n if(pc((allm^hasmark)&~st.act)>iso+rem)return false;\n return true;\n}')
s=s.replace('const auto& tp=T[ti];if(ti<low.ti)continue;','const auto& tp=T[ti];if(ti<low.ti||!template_possible(st,tp))continue;')
s=s.replace('if(tp.s>rem||tp.fcount()!=0||(!activePhase&&ti<low.ti))','if(tp.s>rem||tp.fcount()!=0||(!activePhase&&ti<low.ti)||!template_possible(st,tp))')
# Insert ports incrementally, refusing C6 as early as possible. The finished
# graph is passed unchanged to attach; resource checks still use the old state.
s=s.replace('bool activePhase,int missing,bool farPhase){','bool activePhase,int missing,bool farPhase,const Graph& temp){')
s=s.replace('for(auto [u,v]:sh.edges)if(!q.g.add(z+u,z+v))return;\n for(int i=0;i<sh.n;i++)for(U w=ports[i];w;w&=w-1)if(!q.g.add(z+i,lb(w)))return;','q.g=temp;')
s=s.replace('Key low,bool phase,int missing,bool farPhase=false){','Key low,bool phase,int missing,bool farPhase,Graph& temp,U act){')
s=s.replace('attach(st,ti,ports,low,phase,missing,farPhase);','attach(st,ti,ports,low,phase,missing,farPhase,temp);')
s=s.replace(' if(tp.far&bit(i)){ports[i]=0;ports_rec(st,ti,i+1,rem,ports,low,phase,missing,farPhase);return;}',' if(missing>=0&&!(act&bit(missing))&&rem==0)return;\n if(tp.far&bit(i)){ports[i]=0;ports_rec(st,ti,i+1,rem,ports,low,phase,missing,farPhase,temp,act);return;}')
s=s.replace(' for(int c=1;c<=min(a,rem+1);c++)for(U p:masksBySize[c]){',' int minc=1;for(auto [u,v]:sh.edges)if((u==i&&(tp.leaf&bit(v)))||(v==i&&(tp.leaf&bit(u))))minc=max(minc,3-sh.deg[i]);\n for(int c=minc;c<=min(a,rem+1);c++)for(U p:masksBySize[c]){')
s=s.replace('   ports_rec(st,ti,i+1,rem-(c-1),ports,low,phase,missing,farPhase);','   int v=st.g.n+i;U done=0;bool ok=true;\n   for(U q=p;q;q&=q-1){int u=lb(q);if(!temp.add(v,u)){ok=false;break;}done|=bit(u);}\n   if(ok)ports_rec(st,ti,i+1,rem-(c-1),ports,low,phase,missing,farPhase,temp,act|(c>=2?p:0));\n   for(U q=done;q;q&=q-1){int u=lb(q);temp.e[u]&=~bit(v);temp.e[v]&=~bit(u);}')
s=s.replace('   vector<U> ports(tp.sh->n);\n   ports_rec(st,ti,0,tp.eta,ports,low,activePhase,missing);','   vector<U> ports(tp.sh->n);Graph temp=st.g;int z=temp.n;temp.n+=tp.sh->n;\n   for(auto [u,v]:tp.sh->edges)temp.raw(z+u,z+v);\n   ports_rec(st,ti,0,tp.eta,ports,low,activePhase,missing,false,temp,st.act);')
s=s.replace('   vector<U> ports(tp.sh->n);\n   ports_rec(st,ti,0,tp.eta,ports,low,false,-1,true);','   vector<U> ports(tp.sh->n);Graph temp=st.g;int z=temp.n;temp.n+=tp.sh->n;\n   for(auto [u,v]:tp.sh->edges)temp.raw(z+u,z+v);\n   ports_rec(st,ti,0,tp.eta,ports,low,false,-1,true,temp,st.act);')
# Enumerate only zero, one, or two leaf supports, rather than all subsets.
s=s.replace('       for(U lf=bmask;;lf=(lf-1)&bmask){','       vector<U> leaves{0};if(f<FAR)for(U q=bmask;q;q&=q-1){U u=bit(lb(q));leaves.push_back(u);if(f+1<FAR)for(U w=q&(q-1);w;w&=w-1)leaves.push_back(u|bit(lb(w)));}\n       for(U lf:leaves){')
s=s.replace('         if(!lf)break;\n','')
Path(sys.argv[2]).write_text(s)
